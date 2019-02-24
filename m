From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 09:03:59 +0000
Message-ID: <56273.c466752572@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466752572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That just means you are not passing the `stdenv` argument to the function on line 1.

You can set the arguments like this:
```
nix-build gaming.nix --arg stdenv '(import <nixpkgs> {}).stdenv' --arg fetchurl '(import <nixpkgs> {}).fetchurl' --arg libX11 '(import <nixpkgs> {}).libX11'
```
or better
```
nix-build -E 'with import <nixpkgs> {}; callPackage ./gaming.nix {}'
```
