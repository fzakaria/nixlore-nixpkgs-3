From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn2nix-moretea: init at 2019-04-10
Date: Mon, 29 Apr 2019 15:55:49 +0000
Message-ID: <60429.patch.f748b501e87c@nixpkgs.nixlore.dev>
In-Reply-To: <60429@nixpkgs.nixlore.dev>
References: <60429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60429/commits/f748b501e87cc102f86e2712bd407cb4042dfa45
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yarn2nix-moretea/fetch-source.nix   |   10 +
 .../tools/yarn2nix-moretea/generate.sh        |   40 +
 .../yarn2nix-moretea/yarn2nix/LICENSE.txt     |  674 +++
 .../yarn2nix-moretea/yarn2nix/bin/yarn2nix.js |   90 +
 .../yarn2nix-moretea/yarn2nix/default.nix     |  426 ++
 .../yarn2nix/internal/fixup_bin.js            |   53 +
 .../yarn2nix/internal/fixup_yarn_lock.js      |   49 +
 .../yarn2nix/lib/fixPkgAddMissingSha1.js      |   66 +
 .../yarn2nix/lib/generateNix.js               |  124 +
 .../yarn2nix/lib/mapObjIndexedReturnArray.js  |   21 +
 .../yarn2nix/lib/urlToName.js                 |   21 +
 .../yarn2nix/nix/expectShFunctions.sh         |   30 +
 .../yarn2nix-moretea/yarn2nix/package.json    |   47 +
 .../tools/yarn2nix-moretea/yarn2nix/yarn.lock | 3427 +++++++++++++++
 .../tools/yarn2nix-moretea/yarn2nix/yarn.nix  | 3813 +++++++++++++++++
 pkgs/top-level/aliases.nix                    |    2 -
 pkgs/top-level/all-packages.nix               |    2 +
 17 files changed, 8893 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/fetch-source.nix
 create mode 100755 pkgs/development/tools/yarn2nix-moretea/generate.sh
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/LICENSE.txt
 create mode 100755 pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
 create mode 100755 pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_bin.js
 create mode 100755 pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/nix/expectShFunctions.sh
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix

[nixlore: this patch is 358518 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/yarn2nix-moretea/fetch-source.nix b/pkgs/development/tools/yarn2nix-moretea/fetch-source.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/generate.sh b/pkgs/development/tools/yarn2nix-moretea/generate.sh
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/LICENSE.txt b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/LICENSE.txt
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_bin.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_bin.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/nix/expectShFunctions.sh b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/nix/expectShFunctions.sh
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f748b501e87cc102f86e2712bd407cb4042dfa45.patch
