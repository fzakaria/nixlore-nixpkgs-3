From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimUtils.pluginnames2nix: fixes for non-nixos systems
Date: Sat, 29 Aug 2015 02:34:54 +0000
Message-ID: <9506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9506
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now referring to the nix prefetch scripts through their nixpkgs
derivation in order to make sure their shebang lines are rewritten
properly.  Otherwise nix-prefetch-hg fails on Ubuntu (and probably
Debian) systems, where /bin/sh is not bash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9506
base-commit: d2dce19793069b6104ff7df29af92316e7fe3b50
