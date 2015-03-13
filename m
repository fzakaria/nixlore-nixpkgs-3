From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs: support for HaskellNG
Date: Fri, 13 Mar 2015 13:40:11 +0000
Message-ID: <6786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6786
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides HaskellNG support ghcjs.

@peti, would you mind reviewing this for me, please?

The shenanigans in `pkgs/development/compilers/ghc/7.10.1.nix` are a little gross, but those will go away once RC3 is released.

Also, I have a question regarding style. Is the `isGhcjs` flag a reasonable approach, or would it be cleaner to expose something like `hcName` instead? That would turn `ghcCommand` into `ghc.hcName`, and perhaps remove a couple conditionals.

Thanks!

/cc @jwiegley @tel @ryantrinkle

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6786
base-commit: f6886c62dc2abaf057d33bc74fb0601d37993ebe
