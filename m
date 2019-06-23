From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx11: init at 11.0.3+1
Date: Sun, 23 Jun 2019 13:19:11 +0000
Message-ID: <63574.c504751499@nixpkgs.nixlore.dev>
In-Reply-To: <63574@nixpkgs.nixlore.dev>
References: <63574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63574#issuecomment-504751499
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this seems to be causing an evaluation failure on darwin?

```
error: while querying the derivation named 'openjfx-modular-sdk-11.0.3-11.0.3+1':
while evaluating 'assertValidity' at /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:246:20, called from /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/make-derivation.nix:278:18:
while evaluating 'checkValidity' at /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:227:19, called from /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:247:18:
while evaluating 'hasDeniedUnfreeLicense' at /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:63:28, called from /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:228:8:
while evaluating 'isUnfree' at /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:49:14, called from /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:66:5:
while evaluating 'toList' at /Users/r/code/nixpkgs-devel/lib/lists.nix:270:12, called from /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/check-meta.nix:66:15:
while evaluating the attribute 'meta.license' at /Users/r/code/nixpkgs-devel/pkgs/development/compilers/openjdk/openjfx/11.nix:105:5:
while evaluating the attribute 'meta.license' at /Users/r/code/nixpkgs-devel/pkgs/stdenv/generic/make-derivation.nix:319:19:
attribute 'license' missing, at /Users/r/code/nixpkgs-devel/pkgs/development/compilers/openjdk/openjfx/11.nix:105:15
```
