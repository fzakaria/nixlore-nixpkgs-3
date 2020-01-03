From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 18:05:16 +0000
Message-ID: <76779.rc362904791@nixpkgs.nixlore.dev>
In-Reply-To: <76779.rc362901159@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.rc362901159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362904791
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

libtool was whining about unspecified --tag, and whole project is a mix of C and C++. So I just switched to clang and it built it without a problem.
