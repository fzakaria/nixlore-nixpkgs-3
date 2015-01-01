From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent kerberos changes do not work on Darwin
Date: Thu, 01 Jan 2015 18:10:48 +0000
Message-ID: <5512.c68493455@nixpkgs.nixlore.dev>
In-Reply-To: <5512@nixpkgs.nixlore.dev>
References: <5512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68493455
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that looks fine, I thought I changed serf to incorporate that
change.....
On Jan 1, 2015 12:35 PM, "John Wiegley" notifications@github.com wrote:

> @wkennington https://github.com/wkennington How does this change look?
> 
> diff --git a/pkgs/development/libraries/serf/default.nix b/pkgs/development/libraries/serf/default.nix
> index fb01f17..df87496 100644--- a/pkgs/development/libraries/serf/default.nix+++ b/pkgs/development/libraries/serf/default.nix@@ -18,9 +18,11 @@ stdenv.mkDerivation rec {
> 
>    buildPhase = ''
>      scons PREFIX="$out" OPENSSL="${openssl}" ZLIB="${zlib}" APR="$(echo "${apr}"/bin/_-config)" -        APU="$(echo "${aprutil}"/bin/_-config)" GSSAPI="${kerberos}" CC="${+        APU="$(echo "${aprutil}"/bin/*-config)" CC="${
>            if stdenv.isDarwin then "clang" else "${stdenv.cc}/bin/gcc"-        }"+        }" ${+          if stdenv.isDarwin then "" else "GSSAPI=\"${kerberos}\""+        }
>    '';
> 
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-L/usr/lib";
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68492540.
