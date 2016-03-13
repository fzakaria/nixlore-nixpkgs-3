From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add "cabal clean" invocation to Haskell's generic builder
Date: Sun, 13 Mar 2016 16:30:50 +0000
Message-ID: <13893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13893
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

If I run e.g. `cabal2nix . > default.nix` then the source will be `src = ./.` - i.e. it can include `dist` output. This caused me a fair amount of headaches recently because it resulted in weird linker errors.

I was wondering what you think about including a `cabal clean` in `./pkgs/development/haskell-modules/generic-builder.nix`, maybe only if `dist` exists?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13893
