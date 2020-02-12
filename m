From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Wed, 12 Feb 2020 14:58:35 +0000
Message-ID: <79900.rc378304161@nixpkgs.nixlore.dev>
In-Reply-To: <79900.patch.32ed1c59b3bb@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.patch.32ed1c59b3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r378304161
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/Prelude.nix b/pkgs/development/dhall-modules/Prelude.nix
> @@ -0,0 +1,77 @@
> [...]
> +          }
> +      );
> +
> +in
> +  lib.mapAttrs makePrelude {
> +    # Prelude versions older than 7.0.0 use old-style union literals, which are
> +    # no longer supported by the latest version of the standard
> +    "7.0.0" = {

Do we really need all those versions?
