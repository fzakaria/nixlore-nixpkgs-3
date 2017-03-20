From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 10:24:43 +0000
Message-ID: <24115.c287721509@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-287721509
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I somehow update this line:
```
{ pkgs ? (import <nixpkgs> {}) # Use default nix distro (for now...)
```
Such that it will use a specific nixpkgs release that has `llvm4` available?

My first attempt is:
```
{ pkgs ? (builtins.fetchurl https://nixos.org/channels/nixos-17.03-small/nixexprs.tar.xz)
```
... but this downloads incredibly slowly (need to reference a mirror?) and is potentially wasteful (will Travis-CI cache this download or do I need to use another method?)
