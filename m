From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Tue, 29 Sep 2015 20:06:02 +0000
Message-ID: <10104.c144175337@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-144175337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Thank you for your feedback.  I have fixed what you suggested.

The only thing I left was pkgs in pkgs/development/compilers/sbcl/default.nix because otherwise it is not possible to refer to sbclBootstrap for the default case of sbclBootstrapHost.  Without explicit pkgs arg I get error "undefined variable ‘sbclBootstrap’".

{ stdenv, fetchurl, pkgs, sbclBootstrapHost ? "${pkgs.sbclBootstrap}/bin/sbcl --disable-debugger --no-userinit --no-sysinit", which }:

Please let me know if I need to change anything.
