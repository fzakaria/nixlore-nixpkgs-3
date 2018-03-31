From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git fails on /nix/var/nix/db is not writeable
Date: Sat, 31 Mar 2018 11:53:17 +0000
Message-ID: <38150.c377687706@nixpkgs.nixlore.dev>
In-Reply-To: <38150@nixpkgs.nixlore.dev>
References: <38150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38150#issuecomment-377687706
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nix-prefetch-git](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix-prefetch-scripts/default.nix#L16) (before 18.03) uses the default Nix version, which is 1.11. The module [nixos/modules/services/misc/nix-daemon.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-daemon.nix) removed settings for 1.11 version, because you are using the new Nix version.

Workaround:
* set environment variable NIX_REMOTE to daemon
