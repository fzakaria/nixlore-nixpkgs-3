From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Thu, 18 Jun 2020 09:30:16 +0000
Message-ID: <50925.c645900541@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-645900541
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no. `pkgs.pkgsCross.aarch64-multiplatform.btrfs` and `pkgsCross.armv7l-hf-multiplatform.btrfs-progs` both fail in `zstd`.

The `btrfs-progs` build failure here is another one, only surfacing when you try to build a whole NixOS closure via

```
pkgs.Cross.{…}.nixos ./path-to-configuration.nix).config.system.build.toplevel
```
Weird.
