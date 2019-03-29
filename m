From: "dicarlo2" <dicarlo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel runfiles helper script overwrites PATH
Date: Fri, 29 Mar 2019 03:13:45 +0000
Message-ID: <58516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58516
X-GitHub-Login: dicarlo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`$PATH` is evaluated within nix. Instead, it should be `echo "PATH=\$PATH:${defaultShellPath}"`

https://github.com/NixOS/nixpkgs/blob/673c8193cdb12abf137e6fd58ec6042b7afc5bed/pkgs/development/tools/build-managers/bazel/default.nix#L215

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58516
