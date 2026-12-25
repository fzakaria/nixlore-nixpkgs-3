From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdigidoc: 4.9.1 -> 4.11.2
Date: Fri, 25 Dec 2026 21:34:44 +0000
Message-ID: <607405.patch.b7aedd2834c5@nixpkgs.nixlore.dev>
In-Reply-To: <607405@nixpkgs.nixlore.dev>
References: <607405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607405/commits/b7aedd2834c516cc9f76ff399877fff68d8b12fd
X-GitHub-Login: nixpkgs-ci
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

qdigidoc also switched from RSA to ECDSA recently, so we need to bake
these keys in to get the correct config for the TSS and SmartID
endpoints.

[^1]: https://github.com/open-eid/DigiDoc4-Client/wiki/DeveloperTips

(cherry picked from commit 01dd3cc7a6e325b194f16e01a38a567e9f11a424)
---
 pkgs/by-name/qd/qdigidoc/package.nix          |   27 +-
 pkgs/by-name/qd/qdigidoc/vendor/config.ecc    |    3 +
 pkgs/by-name/qd/qdigidoc/vendor/config.ecpub  |    6 +
 pkgs/by-name/qd/qdigidoc/vendor/config.json   |   55 +-
 pkgs/by-name/qd/qdigidoc/vendor/config.pub    |    8 -
 pkgs/by-name/qd/qdigidoc/vendor/config.rsa    |    5 -
 .../qd/qdigidoc/vendor/estonian-tsl.xml       | 5234 +++++++++++++++++
 pkgs/by-name/qd/qdigidoc/vendor/eu-lotl.xml   |  391 +-
 8 files changed, 5501 insertions(+), 228 deletions(-)
 create mode 100644 pkgs/by-name/qd/qdigidoc/vendor/config.ecc
 create mode 100644 pkgs/by-name/qd/qdigidoc/vendor/config.ecpub
 delete mode 100644 pkgs/by-name/qd/qdigidoc/vendor/config.pub
 delete mode 100644 pkgs/by-name/qd/qdigidoc/vendor/config.rsa
 create mode 100644 pkgs/by-name/qd/qdigidoc/vendor/estonian-tsl.xml

[nixlore: this patch is 1055432 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.ecc b/pkgs/by-name/qd/qdigidoc/vendor/config.ecc
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.ecpub b/pkgs/by-name/qd/qdigidoc/vendor/config.ecpub
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.json b/pkgs/by-name/qd/qdigidoc/vendor/config.json
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.pub b/pkgs/by-name/qd/qdigidoc/vendor/config.pub
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/config.rsa b/pkgs/by-name/qd/qdigidoc/vendor/config.rsa
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/estonian-tsl.xml b/pkgs/by-name/qd/qdigidoc/vendor/estonian-tsl.xml
diff --git a/pkgs/by-name/qd/qdigidoc/vendor/eu-lotl.xml b/pkgs/by-name/qd/qdigidoc/vendor/eu-lotl.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/b7aedd2834c516cc9f76ff399877fff68d8b12fd.patch
