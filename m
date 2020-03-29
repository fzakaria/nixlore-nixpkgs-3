From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Sun, 29 Mar 2020 18:55:09 +0000
Message-ID: <83705.rc399838032@nixpkgs.nixlore.dev>
In-Reply-To: <83705.rc399836473@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev> <83705.rc399836473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#discussion_r399838032
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
> @@ -124,6 +124,24 @@ let
> [...]
> +          # Create the standard schemas directory
> +          rm -rf $out/share/glib-2.0
> +          mkdir -p $out/share/glib-2.0/schemas
> +
> +          # symlink any schema files to the standard schema directory
> +          for d in $out/share/gsettings-schemas/*; do
> +              # Force symlink, in case there are duplicates
> +              ln -fs $d/glib-2.0/schemas/*.xml $out/share/glib-2.0/schemas

We probably should, thanks :+1: It should all work like in FHS environments.
