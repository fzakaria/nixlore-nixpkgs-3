From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gcab: propagate dependencies
Date: Sat, 02 Nov 2019 04:18:17 +0000
Message-ID: <72525.patch.fae720c861d7@nixpkgs.nixlore.dev>
In-Reply-To: <72525@nixpkgs.nixlore.dev>
References: <72525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72525/commits/fae720c861d7a26f27b6eb4f981a16d3160bad79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gcab/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/gcab/default.nix b/pkgs/development/libraries/gcab/default.nix
index 2598b85269fd..c05bb95913e6 100644
--- a/pkgs/development/libraries/gcab/default.nix
+++ b/pkgs/development/libraries/gcab/default.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  # required by libgcab-1.0.pc
+  propagatedBuildInputs = [
+    glib
+  ];
+
   mesonFlags = [
     "-Dinstalled_tests=true"
     "-Dinstalled_test_prefix=${placeholder ''installedTests''}"
