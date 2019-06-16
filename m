From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 20:40:10 +0000
Message-ID: <63241.rc294099409@nixpkgs.nixlore.dev>
In-Reply-To: <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r294099409
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -24,6 +24,26 @@ let
>            '';
>          };
>  
> +        devices = mkOption {
> +          type = with types; listOf str;

Is there a particular reason to prefer magic strings for `devices` over a `fileSystems`-style attrset? It'd make the source/destination far more obvious  for one, and also make duplication/conflicts obvious at the NixOS level.
