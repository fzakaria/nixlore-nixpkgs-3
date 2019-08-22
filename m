From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Thu, 22 Aug 2019 16:33:59 +0000
Message-ID: <65619.rc316775796@nixpkgs.nixlore.dev>
In-Reply-To: <65619.rc316517171@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.rc316517171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r316775796
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,38 @@
> +{ zlib, gcc, stdenv, fetchFromGitHub, overrideCC }:
> +
> +(overrideCC stdenv gcc).mkDerivation rec {

I'm using this because the code here requires g++-specific features. Clang or other C++ compilers will not work. This forces the C++ compiler to be g++. Now by default `stdenv` on Linux will give you g++ and on Darwin will give you clang. This is what caused the build to blow up on Darwin. You could only override on Darwin, but on Linux this is just an explicit annotation that g++ must be used, so it seems reasonable even there.

If we don't use `overrideCC` then we have to use a custom build phase, instead of relying on the `Makefile`, or patch the `Makefile` (since that just pulls `CC` out of the environment).

This annotation shows up occasionally elsewhere (see the Firefox package and Xen packages as well as the LLVM packages).

Your question makes me realize even if we do include `overrideCC` I should document why it's there.
