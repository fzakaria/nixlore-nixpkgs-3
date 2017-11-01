From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] declarative containers: improve example config
Date: Wed, 01 Nov 2017 23:06:27 +0000
Message-ID: <30107.rc148408354@nixpkgs.nixlore.dev>
In-Reply-To: <30107.patch.dc8500165ca4@nixpkgs.nixlore.dev>
References: <30107@nixpkgs.nixlore.dev> <30107.patch.dc8500165ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30107#discussion_r148408354
X-GitHub-Login: rycee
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

Perhaps could try having `system.stateVersion = "${config.system.nixosRelease}";` here? My idea is to automatically keep it up to date…
