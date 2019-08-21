From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to find clang-tidy and clang-format installed with clang-tools
Date: Wed, 21 Aug 2019 12:31:55 +0000
Message-ID: <67188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67188
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While adding the optional support for `gtest` for tiledb, I had to enable the superbuild for tiledb.  Earlier this was off and build was success. Now this needs `clang-tidy` and `clang-format`. I had added `clang-tools` in my nix file. Now as part of this clang-tools are installed. This also contains `clang-tidy` and `clang-format` under `bin`

But it is failing to find these two dependencies:
-- Found Catch: /nix/store/bgwcf63jvdibjwf4va3s0mpi8nwqxvlr-catch2-2.8.0
`-- Not found clang-tidy`
`-- Not found clang-format`
-- Found Doxygen: /nix/store/sh5g53cnwm0a08jr9w4x037k0shs5p7y-doxygen-1.8.15/bin/doxygen (found version "1.8.15") found components:  doxygen missing components:  dot
-- Install prefix is /nix/store/hndxqc12h0ivwg95y2awnazj0d0c8mcs-tiledb
-- Configuring done
-- Generating done

Is there any way where I could force it to look for these libraries in specific path?


### Steps to reproduce
I had tried to created nix file for tiledb-1.5.1. This is available at:

[https://github.com/NixOS/nixpkgs/pull/67187](url)
Running this file gives the error [](https://github.com/NixOS/nixpkgs/pull/67187)
## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
rakeshg@formbay-ml-2-C> nix run nixpkgs.nix-info -c nix-info -m                                                                                                                                                                            ~
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, Formbay ML 2 C, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(rakeshg): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67188
