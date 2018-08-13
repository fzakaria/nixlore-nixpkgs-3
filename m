From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] ntl: Add darwin support
Date: Mon, 13 Aug 2018 23:52:35 +0000
Message-ID: <45000.patch.1bfbe76772b7@nixpkgs.nixlore.dev>
In-Reply-To: <45000@nixpkgs.nixlore.dev>
References: <45000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45000/commits/1bfbe76772b731770ec9fb70db780a53371f7b2b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ntl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ntl/default.nix b/pkgs/development/libraries/ntl/default.nix
index ab50cf1e17ca..96d3be41235a 100644
--- a/pkgs/development/libraries/ntl/default.nix
+++ b/pkgs/development/libraries/ntl/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     sha256 = "04avzmqflx2a33n7v9jj32g83p7m6z712fg1mw308jk5ca2qp489";
   };
 
+  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace DoConfig --replace g++ c++
+  '';
+
   buildInputs = [
     gmp
   ];
