From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdigidoc: 4.9.1 -> 4.11.2
Date: Thu, 24 Dec 2026 10:50:45 +0000
Message-ID: <606852.patch.fe63fc954ab1@nixpkgs.nixlore.dev>
In-Reply-To: <606852@nixpkgs.nixlore.dev>
References: <606852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606852/commits/fe63fc954ab152b2f9b081476646095851d8ea86
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMakeLists.txt has been changed, setting TSL_URL etc doesn't work alone
anymore.
There's a new download_tsl.py script that gets executed now if some
files are missing.

The officially documented[^1] way to build this sandboxed is by putting
the artifacts in the source dir before running the build, and with that,
the python script is not executed.
The Archlinux PKGBUILD uses the same mechanism, so switch to it as well.

[^1]: https://github.com/open-eid/DigiDoc4-Client/wiki/DeveloperTips
---
 pkgs/by-name/qd/qdigidoc/package.nix          |   27 +-
 pkgs/by-name/qd/qdigidoc/vendor/config.json   |   55 +-
 pkgs/by-name/qd/qdigidoc/vendor/config.rsa    |   10 +-
 .../qd/qdigidoc/vendor/estonian-tsl.xml       | 5234 +++++++++++++++++
 pkgs/by-name/qd/qdigidoc/vendor/eu-lotl.xml   |  391 +-
 5 files changed, 5497 insertions(+), 220 deletions(-)
 create mode 100644 pkgs/by-name/qd/qdigidoc/vendor/estonian-tsl.xml

[nixlore: this patch is 1053546 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.json b/pkgs/by-name/qd/qdigidoc/vendor/config.json
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.rsa b/pkgs/by-name/qd/qdigidoc/vendor/config.rsa
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/estonian-tsl.xml b/pkgs/by-name/qd/qdigidoc/vendor/estonian-tsl.xml
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/eu-lotl.xml b/pkgs/by-name/qd/qdigidoc/vendor/eu-lotl.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/fe63fc954ab152b2f9b081476646095851d8ea86.patch
