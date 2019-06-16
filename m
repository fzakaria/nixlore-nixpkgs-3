From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 21:25:49 +0000
Message-ID: <63241.rc294100969@nixpkgs.nixlore.dev>
In-Reply-To: <63241.rc294099409@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.rc294099409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r294100969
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

I'm not particularly against migrating those to a more sensible scheme, and I'd be happy to put the work in for `volumes`. `ports` includes ranges and is a somewhat more ambiguous case, though matching `networking.firewall` in that respect wouldn't be a bad option. Both of those would need compatibility code to support the stringy approach however, and creating new options like this means we'll have to support them even if we change them later.
