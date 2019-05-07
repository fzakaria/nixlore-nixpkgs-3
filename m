From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Tue, 07 May 2019 15:31:49 +0000
Message-ID: <59846.rc281692390@nixpkgs.nixlore.dev>
In-Reply-To: <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev> <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#discussion_r281692390
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -1,7 +1,10 @@
> [...]
> -, google-gflags, libiberty, openssl }:
> +{ stdenv, fetchFromGitHub, fetchpatch, cmake, boost, libevent, double-conversion, glog
> +, google-gflags, gtest, libiberty, openssl }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  disableTests = import ./disable-tests.nix { inherit (stdenv) lib; };
> +  optionals = stdenv.lib.optionals;

```suggestion
  inherit (stdenv.lib) optionals;
```
