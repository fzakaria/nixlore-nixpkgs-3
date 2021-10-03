From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git-with-svn` fails to build
Date: Sun, 03 Oct 2021 11:07:08 +0000
Message-ID: <48302.c932920283@nixpkgs.nixlore.dev>
In-Reply-To: <48302@nixpkgs.nixlore.dev>
References: <48302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48302#issuecomment-932920283
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: require `git svn` as dependency

```nix
{ lib
, pkgs
, stdenv
}:

let
  git = pkgs.git.override { svnSupport = true; };
in

stdenv.mkDerivation {
  buildInputs = [
    git
  ];
}
```
