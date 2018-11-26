From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: allow to disable clusterCidr
Date: Mon, 26 Nov 2018 14:26:33 +0000
Message-ID: <51061.rc236274357@nixpkgs.nixlore.dev>
In-Reply-To: <51061.rc236269264@nixpkgs.nixlore.dev>
References: <51061@nixpkgs.nixlore.dev> <51061.rc236269264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51061#discussion_r236274357
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -1018,9 +1018,9 @@ in {
>              ${if (cfg.controllerManager.rootCaFile!=null)
>                then "--root-ca-file=${cfg.controllerManager.rootCaFile}"
>                else "--root-ca-file=/var/run/kubernetes/apiserver.crt"} \
> +            ${optionalString (cfg.clusterCidr==null) "--allocate-node-cidrs=false"} \

~I don't agree, it's the convention to use `optional*` in cases where there is no `else` case.~

Sorry, scratch that, I should've checked the full diff.. I do agree
