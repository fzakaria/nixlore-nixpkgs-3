From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Emacs fixes
Date: Mon, 13 Nov 2017 00:46:15 +0000
Message-ID: <31579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31579
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds a bunch of packages back in that have been removed by MELPA. This is the only way I've found to be able to get the package set to evaluate. Lots of these packages were done quickly and not in a 'proper' way but the whole point is just to get emacsPackagesNg to evaluate again. 

In the future, we should make sure that this evaluates when merging Emacs packages updates (it hadn't been for a couple of weeks):

```
nix-env -f. -qaA emacsPackagesNg
```

Can we somehow get this into a blocking test? (recurseIntoAttrs maybe?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31579
base-commit: 6f13844bfd61d6b777b3de79b680a18fd1db2dda
