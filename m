From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 17:58:28 +0000
Message-ID: <76779.rc362902815@nixpkgs.nixlore.dev>
In-Reply-To: <76779.rc362900646@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.rc362900646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362902815
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix b/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix
> @@ -0,0 +1,34 @@
> [...]
> +, alsaLib
> +, pkgconfig
> +, writeText
> +, llvmPackages
> +, libtool
> +, writeShellScriptBin
> +}:
> +clangStdenv.mkDerivation {

> Is `clangStdenv` required or could we use normal `stdenv`?



That is a quick solution for libtool prefix errors.
