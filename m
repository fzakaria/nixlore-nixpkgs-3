From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Mon, 08 Apr 2019 20:43:46 +0000
Message-ID: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach has several differences with emacs2nix:

- the updater uses a downloaded `recipes.json` and `archive.json` for commit information, it uses a local checkout only for hashing the recipes
- the generated file is JSON
- the updater is written in emacs lisp
- prefetch errors are put into an `error` key in the JSON, for review + `meta.broken` attributes are generated from it

The updater re-uses the existing generated file to memoize prefetched content-sha256s for commits, thus prefetching should normally be quite fast. The main bottleneck seems to be the `git log` call to determine the latest commit id per recipe file.

I think having the updater written in emacs lisp increases the chances of getting it adopted by Nix' Emacs users, as well as possibilities to integrate more deeply with the melpa library.

To be clear, this is a review request. If people would rather stick with emacs2nix, I'd be happy to help with documenting / improving it.

### cc

I want to get wide input from people interested in emacs in nixos, please excuse spam

https://github.com/NixOS/nixpkgs/issues/11503
https://github.com/NixOS/nixpkgs/pull/59153

@mdorman @phunehehe

### TODO:

- [x] emulate old renames (e.g. `0blayout` -> `_0blayout`)
- [x] handle invalid names (e.g. `@`)
- [x] add commitStable and sha256Stable and port melpa-stable-generated
- [ ] add support for elpa and org
- [x] extract support code from melpa-packages.nix
- [x] Update instructions in `melpa-packages.nix`
- [x] Fix evaluation errors
- [x] Fix bitbucket sources

  if somebody could help track down the infinite recursion, that occurs when trying this .. <3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59189
base-commit: 90096c759be0c68f0fb9d42425ffafea99f40a10
