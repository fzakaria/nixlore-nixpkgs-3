From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Full support for CHICKEN eggs in Nix
Date: Mon, 27 Oct 2014 11:52:44 +0000
Message-ID: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request implements full support for CHICKEN Scheme in Nix. 

For this, we had to patch CHICKEN to support `CHICKEN_REPOSITORY_EXTRA` - a search path for multiple chicken repositories. The patch itself isn't upstream yet, but will hopefully superseded in the next release.

`fetchegg` uses `chicken-install` to retrieve eggs. `eggDerivation` is used to build any CHICKEN egg installable via `chicken-install`. A setup-hook is used to make the eggs available.

We also wrote the [egg2nix](https://github.com/the-kenny/egg2nix) tool which can generate nix-expressions for a given list of chicken eggs including all their dependencies, just like npm2nix does for node packages.

I'm submitting this as a Pull Request to get some feedback on the implementation of the various parts - comments are welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4682
base-commit: e2ada42623f26d51cf7d1253ac0700297e1a9b83
