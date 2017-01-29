From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Meta refactor
Date: Sun, 29 Jan 2017 20:22:38 +0000
Message-ID: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Allow querying `meta` on disallowed derivations &ndash; broken, unfree, etc. But keep checking of the conditions including dependencies when instantiating a derviation.
- ~Better separate the code.~  Moved to #27405.

I was slightly taken aback by the fact that `nix-env -qa` does *not* check dependencies of packages, but I was unable to fix that without a significant performance hit, so I left it as it was.

I tested this fixes #21845, #22102, #7541, hopefully without any caveats.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22277
base-commit: 7dcc3072416be103aca28dfa8d7e07d51744400f
