From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit no longer complains when rev/hash don't match
Date: Sat, 13 May 2017 07:26:18 +0000
Message-ID: <25755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25755
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I couldn't think of a better title so change it as needed. This is non-intuitive behavior specific to the `git-annex` package, but stems from a more annoying quirk of Nix's content-addressing behavior.

The short summary is that `git-annex` does not pull down new sources when its Hackage version changes. Here's why (as far as I can tell).

Although `git-annex` is in the list of Hackage packages (`pkgs/development/haskell-modules/hackage-packages.nix`), it is getting overriden in a separate file (`pkgs/development/haskell-modules/configuration-common.nix`) because the author of the package doesn't actually put everything in Hackage.

`fetchgit` takes both a `rev` argument and a `sha256` argument. The former is derived from the value `git-annex` has in `hackage-packages.nix`. Only on the change in the latter does a re-download of sources occur. This means that changes in `hackage-packages.nix` do not cause any re-download of source, even if I change the `sha256` hash of `git-annex` in `hackage-packages.nix`.

Note that this has already caused a latent bug of sorts in `git-annex` in my checkout of `nixpkgs` (0afb6d789c8bf74825e8cdf6a5d3b9ab8bde4f2d) where the provided hash of the `git-annex` for `fetchgit` is wrong relative to the git tag that will be checked out and this fact will not be picked up if I have previously installed `git-annex` on my machine, but I still get a `git-annex` binary built (or would if I didn't have test failures that probably stem from this problem). This is due to the fact that while `hackage-packages.nix` was automatically updated with the latest `git-annex`, the `sha256` hash in `configuration-common.nix` has not changed.

I could imagine this either being an annoyance with `fetchgit` (perhaps it should re-fetch even on changes in `rev`) or with `git-annex` as well as some documentation on when Nix will and will not re-download sources (related user confusion has cropped up before, e.g. nixos/nix#969).

### Steps to reproduce

1. Check out some version of nixpkgs (e.g. c5badb1) to `$nixpkgsloc`
2. `nix-env -f $nixpkgsloc -iA gitAndTools.git-annex` (you can kill this process after it's finished downloading its sources and dependencies before it starts compiling `git-annex` proper).
3. Now open `pkgs/development/haskell-modules/hackage-packages.nix` and change the `pname`, `version`, and `sha256` of `"git-annex"` to anything you want (I just made all three of them "blahblah", _even the hash_!).
4. Run `nix-env -f $nixpkgsloc -iA gitAndTools.git-annex` again. No re-downloading of sources occurs at all (although `building paths` shows a new path)

## Technical details

* System: 17.09.git.c5badb1 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09.git.0afb6d789cM"
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25755
