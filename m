From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 16:13:16 +0000
Message-ID: <11279.c159951193@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159951193
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickynils looks neat! As a side comment, it'd be really nice to see an implementation for nix-instantiate+nix-copy-closure using [`cmdBuildDerivation`](https://github.com/NixOS/nix/commit/1511aa9f488ba0762c2da0bf8ab61b5fde47305d) like [hydra does](https://github.com/NixOS/hydra/commit/5370be9f52ada02b99ada6e92bb188b25de618f1) — since around nix 1.9 nix-copy-closure for a derivation started to transfer a bunch of extra stuff and `cmdBuildDerivation` seems to address a related problem in a cuter way.

You should probably point out somewhere that using import-from-derivation kills all the remote building fun.
