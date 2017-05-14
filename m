From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix: tries to use nix-prefetch-zip which was removed 3 months ago
Date: Sun, 14 May 2017 12:59:58 +0000
Message-ID: <25776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25776
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-shell -p cabal2nix --run "cabal2nix kazlauskas.cabal --sha256=0 --shell > shell.nix"
*** parsing cabal file: ./kazlauskas.cabal/.: openBinaryFile: inappropriate type (Not a directory)
cabal2nix: nix-prefetch-zip: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```

### Steps to reproduce

Run cabal2nix on [this](https://github.com/nagisa/kazlauskas.me/blob/master/kazlauskas.cabal)

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25776
