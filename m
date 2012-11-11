From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Sun, 11 Nov 2012 15:42:24 +0000
Message-ID: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the default python builder calls easy_install, which will download the dependencies for the package on the fly. This is impure. Also @garbas mentioned that this makes it impossible to deal with circular dependencies e.g. Zope2 and Products.StandardCacheManagers.

Adding --no-deps to the easy_install command stops it from trying to resolve dependencies. The package will be installed on its own. Dependencies will need to be explicitly specified in the nix expression for it to work correctly (this will break loads of the python packages currently in nixpkgs).

Setting "allow_hosts = None" has a similar effect except that the package will fail to install with an error which shows the missing dependency. This does not help in cases where there are circular dependencies.

Neither of these settings should have any effect on python developers who use virtualenv to install packages outside of nixpkgs for development.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185
base-commit: 5406e025943ef1db716cd14b08836f21a01621ef
