From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] python3Packages.gattlib: add pkgs.boost
Date: Fri, 11 Dec 2026 15:23:25 +0000
Message-ID: <600851.patch.abb8bf178410@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/abb8bf178410f6854eb7f13965e0408edd1f7a1b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152325.5fLbp-6Q6FIZm6JL4RcRUXQfLaT_L7BD8F_teOxfQgg@z>

---
 pkgs/development/python-modules/gattlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gattlib/default.nix b/pkgs/development/python-modules/gattlib/default.nix
index 3073ee291ddc..3ed63c1f1c19 100644
--- a/pkgs/development/python-modules/gattlib/default.nix
+++ b/pkgs/development/python-modules/gattlib/default.nix
@@ -12,6 +12,7 @@
   bluez,
   boost,
   glib,
+  pkgs,
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,7 @@ buildPythonPackage rec {
   buildInputs = [
     bluez
     boost
+    pkgs.boost
     glib
   ];
 
