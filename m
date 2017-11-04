From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] declarative containers: improve example config
Date: Sat, 04 Nov 2017 11:38:19 +0000
Message-ID: <30107.rc148928485@nixpkgs.nixlore.dev>
In-Reply-To: <30107.rc148408354@nixpkgs.nixlore.dev>
References: <30107@nixpkgs.nixlore.dev> <30107.rc148408354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30107#discussion_r148928485
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -596,6 +596,8 @@ in
>                    { config, pkgs, ... }:
>                    { services.postgresql.enable = true;
>                      services.postgresql.package = pkgs.postgresql96;
> +                    
> +                    system.stateVersion = "17.03";

yeah, that would be great, but if we go that way, we should go consistently.

See https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/misc/version.nix#L53, for example. It backreferences 16.03
