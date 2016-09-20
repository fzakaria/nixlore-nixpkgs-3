From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: improve compiler wrapper
Date: Tue, 20 Sep 2016 06:48:09 +0000
Message-ID: <18739.rc79544983@nixpkgs.nixlore.dev>
In-Reply-To: <18739.rc79402893@nixpkgs.nixlore.dev>
References: <18739@nixpkgs.nixlore.dev> <18739.rc79402893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18739#discussion_r79544983
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -18,44 +18,46 @@ let ccache = stdenv.mkDerivation rec {
> [...]
>      # will end up calling ccache for the given cacheDir
>      links = extraConfig: stdenv.mkDerivation rec {
>        name = "ccache-links";
>        passthru = {
> -        inherit (stdenv.cc) isClang;
> -        inherit (cc) isGNU;
> +        isClang = unwrappedCC.isClang or false;
> +        isGNU = unwrappedCC.isGNU or false;

But that can be masked by lazy evaluation:
```
nix-repl> with import <nixpkgs> {}; { inherit (pkgs.clang.cc) isClang isGNU; }
{ isClang = true; isGNU = error: attribute ‘isGNU’ missing, at (string):1:28
nix-repl> with import <nixpkgs> {}; { inherit (pkgs.clang.cc) isClang isGNU; }.isClang
true
```
