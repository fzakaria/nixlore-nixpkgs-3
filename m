From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Wed, 06 Jun 2018 23:44:10 +0000
Message-ID: <41589.rc193591706@nixpkgs.nixlore.dev>
In-Reply-To: <41589.patch.9264e8b49b69@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev> <41589.patch.9264e8b49b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#discussion_r193591706
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -360,6 +360,7 @@ in rec {
>        cc       = pkgs.llvmPackages.clang-unwrapped;
>        bintools = pkgs.darwin.binutils;
>        libc     = pkgs.darwin.Libsystem;
> +      libcxx   = pkgs.libcxx;

If we don't pass in `libcxx` here then stdenv is unaffected.
