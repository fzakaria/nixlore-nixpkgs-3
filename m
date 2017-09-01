From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: add combinator to enable DWARF debugging
Date: Fri, 01 Sep 2017 14:53:35 +0000
Message-ID: <28854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28854
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using:
```
$ cat test-strip.nix
with (import ./. {});
with haskell.lib;

haskell.packages.ghc802.override {
  overrides = self: super: {
    microlens = enableDWARFDebugging super.microlens;
  };
}

$ nix-build -A microlens test-strip.nix
$ objdump -t <path-to-so-file>
```
This is useful for gdb debugging, as you finally get haskell symbols in `bt` output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28854
base-commit: 101ccc0629790b8a404904f72e2fbf824de7c169
