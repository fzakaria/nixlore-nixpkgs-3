From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add autoSuspend option
Date: Mon, 01 Jul 2019 01:40:29 +0000
Message-ID: <63790.rc298861049@nixpkgs.nixlore.dev>
In-Reply-To: <63790.rc298850154@nixpkgs.nixlore.dev>
References: <63790@nixpkgs.nixlore.dev> <63790.rc298850154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63790#discussion_r298861049
X-GitHub-Login: chpatrick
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

Doesn't this commit add it, at least for gdm? We could add an `extraDconf` option.
