From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 18:07:40 +0000
Message-ID: <76779.rc362905489@nixpkgs.nixlore.dev>
In-Reply-To: <76779.rc362900646@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.rc362900646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362905489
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

> No I'd like it to live outside of the emacs infrastructure as it's not really emacs-specific. Probably in `pkgs/development/libraries/libtgvoip`.

It's very telega specific (a fork with patches for telega), so it's useless for everything else too. I thought that if one part of telega-server is in melpa overrides, probably all the other parts of it should be there too.
