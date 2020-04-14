From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 14 Apr 2020 09:45:49 +0000
Message-ID: <85169.rc408006715@nixpkgs.nixlore.dev>
In-Reply-To: <85169.patch.5107b24c83a4@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.patch.5107b24c83a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r408006715
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -106,9 +114,11 @@ stdenv.mkDerivation rec {
> [...]
>      zlib
>    ] ++ stdenv.lib.optionals (!stdenv.isDarwin) [
> -    gtkspell2
> +    gdl
> +    gtkspell3
>    ] ++ stdenv.lib.optionals stdenv.isDarwin [
>      cairo
> +    gtk-mac-integration

Blegh, they still did not switch from `GtkApplication` and `GtkosxApplication` fully to `GApplication`.
