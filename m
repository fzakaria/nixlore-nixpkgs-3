From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Wed, 20 Nov 2019 20:26:25 +0000
Message-ID: <70910.c556350138@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-556350138
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When most of the downstream packages have had time to bump to tensorflow 2. I would almost be willing to make an exception to the "only 1 package version for python". This package is pretty much impossible to get without significant effort, for nixos users who need tensorflow<2, they will have a difficult time.

Well as @FRidh suggested, its always possible to take it from an earlier nixpkgs. Since 1.15.0 is in the channels now, that should be as easy as
```nix
let
  tf1_pkgs = let
    nixpkgs-rev = "e89b21504f3e61e535229afa0b121defb52d2a50"; # nixos-unstable from 2019-11-20
  in import (builtins.fetchTarball {
    name = "nixpkgs-${nixpkgs-rev}";
    url = "https://github.com/nixos/nixpkgs/archive/${nixpkgs-rev}.tar.gz";
  }) {};
in
something
```
