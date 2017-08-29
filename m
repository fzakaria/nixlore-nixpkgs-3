From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Figure out what to do with our uses of builtins.match before Nix 1.12 is released
Date: Tue, 29 Aug 2017 22:48:06 +0000
Message-ID: <28718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28718
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick `git grep` against a recent HEAD reveals that we use builtins.match fairly extensively:

```
$ git grep builtins.match
lib/filesystem.nix:                          (map (builtins.match pattern) files);
lib/sources.nix:    in lib.any (re: builtins.match re relPath != null) regexes) src;
nixos/modules/services/misc/geoip-updater.nix:          (x: builtins.match ".*\.(gz|xz)$" x == null) cfg.databases) == [];
nixos/modules/services/misc/geoip-updater.nix:          ${toString (builtins.filter (x: builtins.match ".*\.(gz|xz)$" x == null) cfg.databases)};
pkgs/build-support/fetchgit/default.nix:    matched = builtins.match "(.*).git" base;
pkgs/build-support/fetchgit/default.nix:    appendShort = if (builtins.match "[a-f0-9]*" rev) != null
pkgs/build-support/fetchurl/boot.nix:    let m = builtins.match "mirror://([a-z]+)/(.*)" url; in
pkgs/development/idris-modules/default.nix:      m = builtins.match "(.*)\.nix" name;
pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/default.nix:  match = builtins.match "(.*)\\.patch" name;
pkgs/top-level/impure.nix:            (builtins.filter (n: builtins.match ".*\.nix" n != null || pathExists (path + ("/" + n + "/default.nix")))
```

We need to figure out which regexes will be affected by the change (if any) and fix them.

Also, many of them already behave differently between Linux and Darwin (see https://github.com/NixOS/nix/issues/1537), so we should probably do something about those even before 1.12 😄

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28718
