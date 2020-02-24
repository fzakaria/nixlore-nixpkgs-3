From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: correct license to unfree
Date: Mon, 24 Feb 2020 16:18:01 +0000
Message-ID: <79679.rc383364598@nixpkgs.nixlore.dev>
In-Reply-To: <79679.patch.05a9b7fe2a69@nixpkgs.nixlore.dev>
References: <79679@nixpkgs.nixlore.dev> <79679.patch.05a9b7fe2a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79679#discussion_r383364598
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -26,11 +26,13 @@ let
> [...]
> -      license = lib.licenses.free;
> +      # see http://users.teilar.gr/~g1951d/License.pdf
> +      # quite draconian: non-commercial, no modifications,
> +      # no redistribution, "a single instantiation and no
> +      # network installation"
> +      license = lib.licenses.unfree;
>        homepage = http://users.teilar.gr/~g1951d/;
> +      hydraPlatforms = []; # redistribution not permitted

https://hydra.nixos.org won't build unfree packages regardless of this attribute.
