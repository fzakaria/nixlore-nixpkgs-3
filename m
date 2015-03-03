From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Somewhat more generic emacs packages' builder and a bunch of new emacs packages and metas
Date: Tue, 03 Mar 2015 06:08:51 +0000
Message-ID: <6641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6641
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/6250 by @gridaphobe introduced awesome `package-build.el`-based builder for Emacs packages which simplifies building complicated stuff like `wanderlust` a whole lot. But, regretfully, it is a bit too restrictive and, IMHO, somewhat ugly. Merge with an old builder of mine (generic and simple, but lacking in power) transformed it into the true way to build Emacs packages.

And so I rehashed all Emacs-related stuff to account for this new prowess.

Todo:
- Rewrite most of the old `emacsPackages` using this, will simplify a lot of builders to a point of triviality.

To consider:
- Adding `default` module to emacs package (or wrapper package like `emacsWithPackages`) so that all this `init.el` setup would be done automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6641
base-commit: b9c02fe7a3029def1f5ffbf99c780b121bdf0acc
