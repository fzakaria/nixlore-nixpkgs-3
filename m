From: "R1n4" <r1n4@r1n4.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: 11.1.2 -> 11.2.0
Date: Sat, 02 Jan 2027 05:23:58 +0000
Message-ID: <610441.patch.b95b830c758b@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/b95b830c758b9ad595d84a946318ec80d8a0f1bb
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index e72fbe0f284a..95a426137d96 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -142,11 +142,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
-  version = "11.1.2";
+  version = "11.2.0";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cxtWgeS7GL4xMjFXm479ApbFsBX6NtxTOHS2ObqDgBY=";
+    hash = "sha256-uq5urEptvv+v8ZTiPw/n9yUUSABxuy0PDptww7Sq3tU=";
   };
 
   depsBuildBuild = [
@@ -279,12 +279,6 @@ stdenv.mkDerivation (finalAttrs: {
       sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
       revert = true;
     })
-
-    # Fix compilation of the TLS migration tests when gnutls is available
-    # but libtasn1 is not, as in the minimal build, see #547163.
-    # Submitted upstream, remove when included in a release:
-    # https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg08469.html
-    ./fix-tls-tests-without-tasn1.patch
   ]
   ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
 
