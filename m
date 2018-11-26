From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: allow to disable clusterCidr
Date: Mon, 26 Nov 2018 15:01:20 +0000
Message-ID: <51061.rc236288077@nixpkgs.nixlore.dev>
In-Reply-To: <51061.rc236269264@nixpkgs.nixlore.dev>
References: <51061@nixpkgs.nixlore.dev> <51061.rc236269264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51061#discussion_r236288077
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -1018,9 +1018,9 @@ in {
>              ${if (cfg.controllerManager.rootCaFile!=null)
>                then "--root-ca-file=${cfg.controllerManager.rootCaFile}"
>                else "--root-ca-file=/var/run/kubernetes/apiserver.crt"} \
> +            ${optionalString (cfg.clusterCidr==null) "--allocate-node-cidrs=false"} \

Done
