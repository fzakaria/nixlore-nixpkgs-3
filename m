From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 11:46:20 +0000
Message-ID: <56789.rc263347606@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262414192@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262414192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263347606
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

`mkCert` I think can stay here, because it doesn't require easyCerts to be true, and it fits well in the same file as the component needing the certs.
