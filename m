From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 09:34:47 +0000
Message-ID: <56789.rc262414192@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.ea6985ffc1af@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.ea6985ffc1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262414192
X-GitHub-Login: johanot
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

This is why assigning RBAC rights is nice to have isolated in the "bootstrap-addons" loop. We don't want too many individual units to have access to the clusterAdmin certificates, or run kubectl commands against the cluster. In either case, this unit poses a problem for clusters where `easyCerts = false`. We cannot reference `top.pki.certs` without guarding for `mkIf top.easyCerts`. Preferably, everything easyCerts related should just be declared in pki.nix.
