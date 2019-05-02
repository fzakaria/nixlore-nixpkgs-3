From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yarn2nix: init
Date: Thu, 02 May 2019 14:54:48 +0000
Message-ID: <60772.patch.cca02d4c044b@nixpkgs.nixlore.dev>
In-Reply-To: <60772@nixpkgs.nixlore.dev>
References: <60772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60772/commits/cca02d4c044bf93300d415269dbc980d882ac934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yarn2nix/bin/yarn2nix.js            |   89 +
 pkgs/development/tools/yarn2nix/default.nix   |  416 ++
 .../tools/yarn2nix/internal/fixup_bin.js      |   53 +
 .../yarn2nix/internal/fixup_yarn_lock.js      |   49 +
 .../yarn2nix/lib/fixPkgAddMissingSha1.js      |   66 +
 .../tools/yarn2nix/lib/generateNix.js         |  106 +
 .../yarn2nix/lib/mapObjIndexedReturnArray.js  |   21 +
 .../tools/yarn2nix/lib/urlToName.js           |   21 +
 .../tools/yarn2nix/nix/expectShFunctions.sh   |   30 +
 pkgs/development/tools/yarn2nix/package.json  |   47 +
 pkgs/development/tools/yarn2nix/yarn.lock     | 3427 +++++++++++++++
 pkgs/development/tools/yarn2nix/yarn.nix      | 3813 +++++++++++++++++
 pkgs/top-level/aliases.nix                    |    2 -
 pkgs/top-level/all-packages.nix               |    3 +
 14 files changed, 8141 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/development/tools/yarn2nix/bin/yarn2nix.js
 create mode 100644 pkgs/development/tools/yarn2nix/default.nix
 create mode 100755 pkgs/development/tools/yarn2nix/internal/fixup_bin.js
 create mode 100755 pkgs/development/tools/yarn2nix/internal/fixup_yarn_lock.js
 create mode 100644 pkgs/development/tools/yarn2nix/lib/fixPkgAddMissingSha1.js
 create mode 100644 pkgs/development/tools/yarn2nix/lib/generateNix.js
 create mode 100644 pkgs/development/tools/yarn2nix/lib/mapObjIndexedReturnArray.js
 create mode 100644 pkgs/development/tools/yarn2nix/lib/urlToName.js
 create mode 100644 pkgs/development/tools/yarn2nix/nix/expectShFunctions.sh
 create mode 100644 pkgs/development/tools/yarn2nix/package.json
 create mode 100644 pkgs/development/tools/yarn2nix/yarn.lock
 create mode 100644 pkgs/development/tools/yarn2nix/yarn.nix

[nixlore: this patch is 318132 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix/bin/yarn2nix.js
diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
diff --git a/pkgs/development/tools/yarn2nix/internal/fixup_bin.js b/pkgs/development/tools/yarn2nix/internal/fixup_bin.js
diff --git a/pkgs/development/tools/yarn2nix/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix/internal/fixup_yarn_lock.js
diff --git a/pkgs/development/tools/yarn2nix/lib/fixPkgAddMissingSha1.js b/pkgs/development/tools/yarn2nix/lib/fixPkgAddMissingSha1.js
diff --git a/pkgs/development/tools/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix/lib/generateNix.js
diff --git a/pkgs/development/tools/yarn2nix/lib/mapObjIndexedReturnArray.js b/pkgs/development/tools/yarn2nix/lib/mapObjIndexedReturnArray.js
diff --git a/pkgs/development/tools/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix/lib/urlToName.js
diff --git a/pkgs/development/tools/yarn2nix/nix/expectShFunctions.sh b/pkgs/development/tools/yarn2nix/nix/expectShFunctions.sh
diff --git a/pkgs/development/tools/yarn2nix/package.json b/pkgs/development/tools/yarn2nix/package.json
diff --git a/pkgs/development/tools/yarn2nix/yarn.lock b/pkgs/development/tools/yarn2nix/yarn.lock
diff --git a/pkgs/development/tools/yarn2nix/yarn.nix b/pkgs/development/tools/yarn2nix/yarn.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cca02d4c044bf93300d415269dbc980d882ac934.patch
