From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: User environment not updating to system binaries/libraries (persistent)
Date: Thu, 03 May 2018 23:21:24 +0000
Message-ID: <39955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is occurring with something that has to link `ffmpeg-full` and `graphicsmagick` while compiling.
`/nix/store/zk9pppcfihpb9067c55kxkh4glzzr1dg-go-1.10.1/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1`
`/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lGraphicsMagick`
`/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lavcodec`
`/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lavutil`
`/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lavformat`
`/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lswscale`
`collect2: error: ld returned 1 exit status`

### Steps to reproduce
Attempt to compile something that uses ffmpeg and the aforementioned linker options.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132229.7cbf6ca1c84 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132229.7cbf6ca1c84, nixos-unstable-18.09pre138871.af55a0c3002, nixpkgs-18.09pre139130.b30c6d79503"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39955
