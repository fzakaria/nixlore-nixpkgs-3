From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] ledger: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:28 +0000
Message-ID: <600851.patch.beafb9ab1b21@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/beafb9ab1b2101496674cf802eaf196535a4b9a6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152328.XsrlK2Exi_kNCzrr-u1a8kab2ZW57V3jUdJCn6JFheU@z>

---
 pkgs/by-name/le/ledger/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/le/ledger/package.nix b/pkgs/by-name/le/ledger/package.nix
index 233e6c9c7caf..9b6e64be05d7 100644
--- a/pkgs/by-name/le/ledger/package.nix
+++ b/pkgs/by-name/le/ledger/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals usePython [ "py" ];
 
   buildInputs = [
+    boost
     gmp
     mpfr
     libedit
@@ -51,18 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals gpgmeSupport [
     gpgme
   ]
-  ++ (
-    if usePython then
-      [
-        python3
-        (boost.override {
-          enablePython = true;
-          python = python3;
-        })
-      ]
-    else
-      [ boost ]
-  );
+  ++ lib.optionals usePython [
+    python3
+    python3.pkgs.boost
+  ];
 
   nativeBuildInputs = [
     cmake
