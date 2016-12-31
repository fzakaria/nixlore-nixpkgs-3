From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.html5lib: revert the update
Date: Sat, 31 Dec 2016 08:26:49 +0000
Message-ID: <21544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21544
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently html5lib was bumped. This caused more packages to fail than I had noticed. PR's are now opened to use the older version of html5lib for certain libraries/applications, however, having multiple versions of a Python library in the same closure causes trouble, so this is something we really don't want.

Therefore, either all dependents have to be fixed in order to use the latest html5lib or we revert the html5lib bump. The former isn't going to work so I am planning to do the latter.


## Technical details

This applies to both stable and unstable.

# Related issues:

Original bump: https://github.com/NixOS/nixpkgs/pull/21299
Additional fixes: 
Calibre issue: https://github.com/NixOS/nixpkgs/issues/21504
Bleach issue: https://github.com/NixOS/nixpkgs/pull/21450
Flexget issue: https://github.com/NixOS/nixpkgs/pull/21543

cc @phanimahesh @mdorman @spacekitteh @grahamc @tari

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21544
