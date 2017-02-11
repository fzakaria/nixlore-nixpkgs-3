From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 15:45:11 +0000
Message-ID: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I cannot find any documentation how to override compile flags for a single package.

For example, I want to build `pkgs.dmenu` with `-O3` and `-march=native`.
One step further, I'd love to have a helper function I could pass packages to, which automatically overrides certain flags, E.G.:

```nix
let
  dmenu = util.optimizeWithFlags [ "-O3", "-march=native" ] pkgs.dmenu;
  mutt = util.optimizeWithFlags [ "-march=native" ] pkgs.mutt;
in
  [ mutt dmenu ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22668
