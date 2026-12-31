From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] ebook_tools: 0.2.2 -> 0.2.3, switch to KDE upstream
Date: Thu, 31 Dec 2026 19:51:46 +0000
Message-ID: <609932.patch.227759cb24b5@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/227759cb24b546328d7d27184530e22f27018c73
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sourceforge project is long dead, there is now a KDE fork, so use that.
---
 pkgs/by-name/eb/ebook_tools/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/eb/ebook_tools/package.nix b/pkgs/by-name/eb/ebook_tools/package.nix
index 601500756a76..2508928d3a3b 100644
--- a/pkgs/by-name/eb/ebook_tools/package.nix
+++ b/pkgs/by-name/eb/ebook_tools/package.nix
@@ -10,23 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ebook-tools";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/ebook-tools/ebook-tools-${finalAttrs.version}.tar.gz";
-    sha256 = "1bi7wsz3p5slb43kj7lgb3r6lb91lvb6ldi556k4y50ix6b5khyb";
+    url = "mirror://kde/stable/ebook-tools/ebook-tools-${finalAttrs.version}.tar.xz";
+    hash = "sha256-SIRkth2HkONr1E+6B8F8KoMXhSAwk0W43oMQin7EtL8=";
   };
 
-  # Fix the build with CMake 4.
-  #
-  # See: <https://sourceforge.net/p/ebook-tools/bugs/14/>
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        'cmake_minimum_required(VERSION 2.4.0)' \
-        'cmake_minimum_required(VERSION 3.10)'
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
