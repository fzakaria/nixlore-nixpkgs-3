From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghcjs: properly wrap binaries in environment
Date: Wed, 06 May 2015 20:07:39 +0000
Message-ID: <7734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7734
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes [the problem](https://github.com/NixOS/nixpkgs/pull/7719#issuecomment-99578013) that @dnhgff brought to my attention. Without this patch, `ghcjs --make` can't find the packages installed by Nix.

**Another consideration:**

I believe we ought to have a separate set of env vars for GHCJS, so programs compiled via GHCJS find the correct libs/compiler. This would entail editing [`pkgs/development/haskell-modules/ghc-paths-nix.patch`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/ghc-paths-nix.patch) so that the the env vars queried are predicated on the compiler. A simple ~~`#ifdef __GHCJS__`~~ `#ifdef ghcjs_HOST_OS` should do.

@peti how does that sound? If you agree, I'll add that to this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7734
base-commit: 3f88df10ca44d7ec76c97d78bee0b38f28863cea
