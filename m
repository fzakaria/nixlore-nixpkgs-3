From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDB is missing on macOS
Date: Mon, 26 Feb 2018 17:43:33 +0000
Message-ID: <35677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35677
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The GDB package (8.0.1) on macOS does not contain GDB:

```
$ nix build -f channel:nixos-17.09 gdb --argstr system x86_64-darwin

$ ls -l ./result/
total 16
dr-xr-xr-x 2 root root 4096 Jan  1  1970 include
dr-xr-xr-x 2 root root 4096 Jan  1  1970 lib
dr-xr-xr-x 2 root root 4096 Jan  1  1970 nix-support
dr-xr-xr-x 4 root root 4096 Jan  1  1970 share
```

The build log contains:
```
*** This configuration is not supported in the following subdirectories:
    zlib gdb sim
```

GDB 7.12.1 from the 17.03 channel did work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35677
