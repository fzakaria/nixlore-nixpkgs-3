From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 17 Dec 2015 11:50:38 +0000
Message-ID: <11279.c165433515@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-165433515
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easiest way to test this:

Single-line install with `nix-env`:
```
nix-env -iA config.system.build.nixos-rebuild --arg configuration '{}' -I nixpkgs=https://github.com/rickynils/nixpkgs/archive/nixos-rebuild-remote.tar.gz -f '<nixpkgs/nixos>'
```
The run with `_NIXOS_REBUILD_REEXEC=1` to keep `nixos-rebuild` from re-executing with the the version in `NIX_PATH`:
```
_NIXOS_REBUILD_REEXEC=1 nixos-rebuild ...
```
This way, you can try this out with any existing NixOS configuration.
