From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does stdenv need to be a derivation?
Date: Thu, 06 Jul 2017 16:32:14 +0000
Message-ID: <27178.c313449295@nixpkgs.nixlore.dev>
In-Reply-To: <27178@nixpkgs.nixlore.dev>
References: <27178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27178#issuecomment-313449295
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also used in a few places to include `stdenv` in VM tests that need to perform a build, e.g.
```
nixos/tests/containers-ipv4.nix:      virtualisation.pathsInNixDB = [ pkgs.stdenv ];
```
