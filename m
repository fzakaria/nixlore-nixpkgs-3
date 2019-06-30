From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add autoSuspend option
Date: Sun, 30 Jun 2019 23:20:30 +0000
Message-ID: <63790.rc298853592@nixpkgs.nixlore.dev>
In-Reply-To: <63790.rc298850154@nixpkgs.nixlore.dev>
References: <63790@nixpkgs.nixlore.dev> <63790.rc298850154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63790#discussion_r298853592
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -176,10 +184,33 @@ in
> [...]
> +        buildCommand = ''
> +          ${pkgs.gnome3.dconf}/bin/dconf compile $out ${customDconf}/dconf
> +        '';
> +      };
> +    in pkgs.stdenv.mkDerivation {
> +      name = "dconf-gdm-profile";
> +      buildCommand = ''
> +        echo "file-db:${customDconfDb}" > $out

Currently there's no real way to do this in Nix though so it would be best to do what upstream has
