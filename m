From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 13:03:23 +0000
Message-ID: <56789.rc262486893@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262414192@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262414192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262486893
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
> @@ -91,44 +112,69 @@ in
> [...]
> +      in ''
> +        ${top.lib.mkWaitCurl (with top.pki.certs.clusterAdmin; {
> +          path = "/";
> +          cacert = top.caFile;
> +          inherit cert key;
> +        })}
> +
> +        kubectl -s ${top.apiserverAddress} --certificate-authority=${top.caFile} --client-certificate=${top.pki.certs.clusterAdmin.cert} --client-key=${top.pki.certs.clusterAdmin.key} apply -f ${concatStringsSep " \\\n -f " files}

Ok, i get the point about the access to clusterAdmin certs and the easyCerts. 

I just found by delaying the startup of `kube-addon-manager` until it can do its work, that `flannel` needs its roles earlier.

I also created a different oneshot service for the `bootstrapAddons` set to activate this as soon as the apiserver was online but threw it away because i was confused if there would be any "pod creation requests" involved.

The `bootstrapAddons` confuses me when thinking about the startup order, i'd rather think of it as a `bootstrapAccessControl` or similar to just do this only on the master right after the `kube-apiserver` is working, which is the intention of bootstrapAddons, right?

> Preferably, everything easyCerts related should just be declared in pki.nix.

Agree, do you think of the mkCert calls here as well?
