From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross
Date: Mon, 22 Jan 2018 23:56:55 +0000
Message-ID: <34180.rc163107399@nixpkgs.nixlore.dev>
In-Reply-To: <34180.patch.f57fc787fd33@nixpkgs.nixlore.dev>
References: <34180@nixpkgs.nixlore.dev> <34180.patch.f57fc787fd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34180#discussion_r163107399
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/5.2.nix b/pkgs/development/tools/misc/texinfo/5.2.nix
> @@ -19,6 +26,13 @@ stdenv.mkDerivation rec {
>      installTargets="install install-tex";
>    '';
>  
> +  configureFlags =
> +    stdenv.lib.optional stdenv.isSunOS "AWK=${gawk}/bin/awk"
> +    ++ optionals crossCompiling [
> +      "PERL=${buildPackages.perl}/bin/perl"
> +      "BUILD_CC=${buildPackages.stdenv.cc.targetPrefix}gcc"

Should be not needed anymore?
