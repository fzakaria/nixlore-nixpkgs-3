From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix macOS build
Date: Fri, 17 Apr 2020 19:11:14 +0000
Message-ID: <85455.patch.25ac058364ae@nixpkgs.nixlore.dev>
In-Reply-To: <85455@nixpkgs.nixlore.dev>
References: <85455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85455/commits/25ac058364aebb89b5b1f1c28a8c30c3b2574b8e
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index ef739ba9e02f..cc59699e41df 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -25,9 +25,10 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [
     makeWrapper
-    autoPatchelfHook
     unzip
-  ];
+  ] ++
+    # leave macOS binaries unpatched since autoPatchelfHook doesn't work there
+    (if stdenv.isDarwin then [] else [ autoPatchelfHook ]);
 
   buildInputs = [
     stdenv.cc.cc.lib
