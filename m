From: "jbmusso" <jbmusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arion package build failure on Mac Os X ("OSError: AF_UNIX path too long" error when building docker)
Date: Mon, 28 Oct 2019 16:15:25 +0000
Message-ID: <71993.c547023591@nixpkgs.nixlore.dev>
In-Reply-To: <71993@nixpkgs.nixlore.dev>
References: <71993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71993#issuecomment-547023591
X-GitHub-Login: jbmusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it.
Current `master` builds fine, though on a different setup (MacBook's keyboard being, err, replaced):

`nix run nixpkgs.nix-info -c nix-info -m`
```
- system: `"x86_64-darwin"`
- host os: `Darwin 16.7.0, macOS 10.12.6`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.3.1`
- channels(jb): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
- channels(root): `"nixpkgs-18.09pre144572.9720833743f"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Using:
```nix
{ pkgs ? import <nixpkgs> {} }:
let 
  arionPkg = pkgs.callPackage (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "3e639196de915247f71f3395c53ee2f52d472d34"; # 20191028 Monday
    sha256 = "1iyzqxz988xg78q8hh6sldy09n5h9hb6h7rsvl4vsncs792lzp5q";
  }) {};
in arionPkg.arion
```
