From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 02 Jan 2019 19:50:19 +0000
Message-ID: <50866.c450965918@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-450965918
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will not have a look at this the next few days, so you could just fix the
few packages right away as it is only string-replacement in 11 packages. (`target/release` -> `$releaseDir`)

```
$ ag -l 'target/release'
pkgs/development/tools/rust/racerd/default.nix
pkgs/development/tools/misc/ycmd/default.nix
pkgs/build-support/rust/default.nix
pkgs/tools/text/ripgrep/default.nix
pkgs/tools/misc/vdirsyncer/default.nix
pkgs/tools/misc/fd/default.nix
pkgs/tools/misc/bat/default.nix
pkgs/applications/altcoins/zcash/librustzcash/default.nix
pkgs/applications/networking/dyndns/cfdyndns/default.nix
pkgs/applications/misc/alacritty/default.nix
pkgs/applications/window-managers/wtftw/default.nix
```

This should probably also mentioned in the changelog since this also affects out-of-tree rust packages.
