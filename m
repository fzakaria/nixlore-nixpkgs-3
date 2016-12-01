From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Thu, 01 Dec 2016 19:11:43 +0000
Message-ID: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few days ago I proposed on the mailing list to unify a way how we update packages. This is an initial attempt at that.

To update one package by attribute name run (from the root of ``nixpkgs`` repo):

    $ nix-shell update.nix --argstr package firefox-beta-bin

To update all package maintained by me (@garbas) then run:

    $ nix-shell update.nix --argstr maintainer garbas

I only implemented update script for ``firefox-bin`` since it was on my list for quite some time (I replaced ruby with bash). I added ``passthru.updateScript`` attribute to ``firefox-bin`` expression which is expected to be executable script which updated ``nixpkgs`` to updated version of ``firefox-bin``.

- ``passthru.updateScript`` can be implemented in any language. We should not limit that.
- initially every maintainer should run ``nix-shell update.nix ... `` on their own. at later point we can automate this or not, we'll see.
- I agree that ``updateScript`` for ``firefox-bin`` is ugly (I'll improve it later), but I just needed something to show of how I imagined update scripts to work. also and I had no clue how to change that ruby script.
- ``update.nix`` arguments are discussable. maybe we need few more maybe error outputs should be better. most likely the answer is yes. Lets discuss what should we add / remove / ...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20844
base-commit: 469e5e7768cf850ac4c5a8e6df43a52f209c3b79
