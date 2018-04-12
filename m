From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/83] curaLulzbot: use GTK 3.0
Date: Thu, 12 Apr 2018 15:55:50 +0000
Message-ID: <38858.patch.1d583a41e18a@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/1d583a41e18a3d6f192af215c1d30062d67932d2
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cura/lulzbot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cura/lulzbot.nix b/pkgs/applications/misc/cura/lulzbot.nix
index 4d13e62bdfec..dc506989ce81 100644
--- a/pkgs/applications/misc/cura/lulzbot.nix
+++ b/pkgs/applications/misc/cura/lulzbot.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, dpkg, bash, python27Packages }:
+{ stdenv, fetchurl, dpkg, bash, python27Packages, wrapGAppsHook }:
 
 let
   py = python27Packages;
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   python_deps = with py; [ pyopengl pyserial numpy wxPython30 power setuptools ];
   pythonPath = python_deps;
   propagatedBuildInputs = python_deps;
-  buildInputs = [ dpkg bash py.wrapPython ];
+  buildInputs = [ dpkg bash py.wrapPython wrapGAppsHook ];
 
   phases = [ "unpackPhase" "installPhase" ];
   unpackPhase = "dpkg-deb -x ${src} ./";
