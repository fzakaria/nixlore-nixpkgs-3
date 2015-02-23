From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove stdenv.isBSD
Date: Mon, 23 Feb 2015 09:09:23 +0000
Message-ID: <6528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6528
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is a BSD derived OS, however there are vast differences between Darwin and open source BSDs (e.g. the graphics stack), so adding Darwin to `isBSD` diminishes its usefulness.

Darwin was added to `isBSD` by this commit for Darwin fixes: 3e8344d334d42824ac3061a919ac15b19a1bf21d

Adding Darwin to `isBSD` more or less broke the functionality of the following:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/zpaq/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/zpaq/zpaqd.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/tree/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/chicken/default.nix3
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libffi/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6528
base-commit: 9240070334d27f82497d8f3ed48ab733215bd4fd
