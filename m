From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Tue, 29 Sep 2015 21:03:02 +0000
Message-ID: <10104.c144190871@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-144190871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> { stdenv, fetchurl, pkgs, sbclBootstrapHost ? "${pkgs.sbclBootstrap}/bin/sbcl --disable-debugger --no-userinit --no-sysinit", which }:

I'm fairly confident that the following should evaluate fine:

``` nix
{ stdenv, fetchurl, sbclBootstrap, which
, sbclBootstrapHost ? "${sbclBootstrap}/bin/sbcl --disable-debugger --no-userinit --no-sysinit" }:

```

(I used very similar idioms already and I re-tested now with an expression almost identical to this.)
