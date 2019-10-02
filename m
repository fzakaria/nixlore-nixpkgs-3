From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pykde4: Do not build on Hydra
Date: Wed, 02 Oct 2019 18:39:14 +0000
Message-ID: <70264.patch.260ef791a365@nixpkgs.nixlore.dev>
In-Reply-To: <70264@nixpkgs.nixlore.dev>
References: <70264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70264/commits/260ef791a365474623aeb1de6b16aaef548cf194
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pykde4 is not used in Nixpkgs, so it is not appropriate to build on Hydra.
---
 pkgs/development/python-modules/pykde4/default.nix | 1 +
 pkgs/development/python-modules/pykde4/kdelibs.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pykde4/default.nix b/pkgs/development/python-modules/pykde4/default.nix
index 913453962eb5..d2c66c8cd2c3 100644
--- a/pkgs/development/python-modules/pykde4/default.nix
+++ b/pkgs/development/python-modules/pykde4/default.nix
@@ -37,6 +37,7 @@ in stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     platforms = platforms.linux;
+    hydraPlatforms = platforms.none;
     description = "Python bindings for KDE";
     license = with licenses; [ gpl2 lgpl2 ];
     homepage = https://api.kde.org/pykde-4.3-api/;
diff --git a/pkgs/development/python-modules/pykde4/kdelibs.nix b/pkgs/development/python-modules/pykde4/kdelibs.nix
index d13898ca6dcd..7c21be17e65c 100644
--- a/pkgs/development/python-modules/pykde4/kdelibs.nix
+++ b/pkgs/development/python-modules/pykde4/kdelibs.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     platforms = platforms.linux;
+    hydraPlatforms = platforms.none;
     homepage = http://www.kde.org;
     license = with licenses; [ gpl2 fdl12 lgpl21 ];
     maintainers = with maintainers; [ gnidorah ];
