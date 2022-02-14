From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: Add option nix.registry
Date: Mon, 14 Feb 2022 13:09:10 +0000
Message-ID: <84125.c1039066465@nixpkgs.nixlore.dev>
In-Reply-To: <84125@nixpkgs.nixlore.dev>
References: <84125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84125#issuecomment-1039066465
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`<nixpkgs>` doesn't work in a flake because in pure evaluation mode, you don't have access to the Nix search path (`NIX_PATH`).

Here is what I do:
```
nix.registry.nixpkgs.flake = nixpkgs;
```
where `nixpkgs` is the Nixpkgs flake. See here: https://www.tweag.io/blog/2020-07-31-nixos-flakes/
