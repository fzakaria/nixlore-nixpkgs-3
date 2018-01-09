From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Force `doCheck` to be false when we are cross compiling
Date: Tue, 09 Jan 2018 01:28:03 +0000
Message-ID: <33603.rc160300123@nixpkgs.nixlore.dev>
In-Reply-To: <33603@nixpkgs.nixlore.dev>
References: <33603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33603#discussion_r160300123
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
>    # Darwin (http://thread.gmane.org/gmane.comp.gnu.core-utils.bugs/19351),
>    # and {Open,Free}BSD.
>    # With non-standard storeDir: https://github.com/NixOS/nix/issues/512
> -  doCheck = hostPlatform == buildPlatform
> +  doCheck = true; # not cross
>      && hostPlatform.libc == "glibc"
>      && builtins.storeDir == "/nix/store";

bad syntax
