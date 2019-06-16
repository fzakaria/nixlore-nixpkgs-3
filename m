From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 20:59:25 +0000
Message-ID: <63241.rc294100037@nixpkgs.nixlore.dev>
In-Reply-To: <63241.rc294099409@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.rc294099409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r294100037
X-GitHub-Login: duckfullstop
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

I've mostly done it this way as the `volumes` and `ports` options also chose this colon-delimited, docker-esque way. I'd probably agree that the `fileSystems`-esque nixy approach makes more sense for our uses, but if we're going to do that, then we'll have to also implement the same concept for those options as well (otherwise we'll have a mishmash of different methods).
