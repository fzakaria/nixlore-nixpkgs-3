From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdelibs: improvements
Date: Wed, 07 Oct 2015 02:12:49 +0000
Message-ID: <10266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10266
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed impurities automatically added
to listings derived from both `XDG_CONFIG_DIRS`
and `XDG_DATA_DIRS` that refers to hardcoded
paths.

This shoud allow us to use `kbuildsycoca4` tool
at build time, generating identical builds of
the database independent on the distribution
nix is based on.

Tests:
-  Built as part of digikam package which make use
  of this syscoca builder tool at build time to
  generate an immutable database. Everything still
  run fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10266
base-commit: e165b5d209a92f180733a7c152114a257d555cad
