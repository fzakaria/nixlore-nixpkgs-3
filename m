From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Sun, 20 Dec 2026 20:47:00 +0000
Message-ID: <582441.rc4994938111@nixpkgs.nixlore.dev>
In-Reply-To: <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev> <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#discussion_r4994938111
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -534,7 +533,13 @@ rec {
> [...]
> -    postInstall = common.moveBins;
> +    postInstall =
> +      # install himktables in separate output for use in cross compilation
> +      ''
> +        mkdir -p $dev/bin
> +        cp texk/web2c/himktables $dev/bin/himktables
> +      ''
> +      + common.moveBins;

I believe this is not needed anymore. hitex now comes with precomputed tables. It should, at least.
