From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 17:59:24 +0000
Message-ID: <76779.rc362903084@nixpkgs.nixlore.dev>
In-Reply-To: <76779.rc362900646@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.rc362900646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362903084
X-GitHub-Login: adisbladis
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

No I'd like it to live outside of the emacs infrastructure as it's not really emacs-specific. Probably in `pkgs/development/libraries/libtgvoip`.
