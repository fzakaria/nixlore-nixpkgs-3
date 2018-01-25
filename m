From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix fails to cross-compile for armv7 due to it using cross-compiled perl during the build
Date: Thu, 25 Jan 2018 23:12:43 +0000
Message-ID: <34273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Error is

    /nix/store/ldwy8j2gbd01v6b7xw5663dirpzkmzyj-builder.sh: line 25:
      /nix/store/05v0bipbd5j9633fwak5x9n88cb5n11d-perl-5.24.3-arm-unknown-linux-gnueabihf/bin/perl:
      cannot execute binary file: Exec format error

Cross-compiling from x86

### Steps to reproduce

With latest master(4fec62d01d9):

    nix-build '<nixpkgs>' -A nix \
      --arg crossSystem '(import <nixpkgs/lib>).systems.examples.armv7l-hf-multiplatform'

@Ericson2314 @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34273
