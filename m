From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:10:57 +0000
Message-ID: <56789.rc263014760@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262414192@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262414192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263014760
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

Removed the bootstrapping in https://github.com/NixOS/nixpkgs/commit/6e9037fed0ce0b55ef37188ec1a58e18e196a780
