From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [wip] Eval darwin
Date: Fri, 11 Mar 2016 21:28:44 +0000
Message-ID: <13844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13844
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few instances of "stdenv.glibc" in top-level that will cause 

``` sh
nix-env -qaP \* --drv-path --out-path
```

to fail. I'm trying to get those to work on darwin or else you get lots of

```
error: attribute ‘glibc’ missing, at /Users/matthew/Projects/nixpkgs/pkgs/applications/audio/baudline/default.nix:39:27
(use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13844
base-commit: 329addf0b3e4c58f258031757ec110f0e1fdce23
