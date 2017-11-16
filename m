From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Structured maintainers
Date: Thu, 16 Nov 2017 12:09:47 +0000
Message-ID: <31739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31739
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enables having proper metadata about maintainers, which is useful for https://github.com/NixOS/rfcs/pull/19 (maintainers file) / https://github.com/NixOS/rfcs/pull/21 (PR's on Hydra).

###### Example
```
nix-instantiate --strict --eval . -A pkgs.keen4.meta.maintainers
[ { GitHub = "edolstra"; IRC = "niksnut"; email = "eelco.dolstra@logicblox.com"; name = "Eelco Dolstra"; } ]
```

###### Things done
Verified that not everything is completely broken by running:
```
nix-build nixos/tests/boot.nix 
nix-build nixos/tests/firefox.nix
```
###### Why the manipulation of the data structure at the bottom of the file?
If  `addGitHub`  would not be applied to the attrset, then  keys of the attrset  cannot be observed when accessing them via `pkgs.my_pkg.meta.maintainers`.

###### Remaining questions
- [ ] Is setting IRC to null if not defined desired behavior?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31739
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
