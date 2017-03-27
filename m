From: "Matthew Maurer" <matthew.r.maurer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] functoria: Disable for ocaml < 4.03
Date: Mon, 27 Mar 2017 21:44:17 +0000
Message-ID: <24393.patch.bb417ab1ace3@nixpkgs.nixlore.dev>
In-Reply-To: <24393@nixpkgs.nixlore.dev>
References: <24393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24393/commits/bb417ab1ace3480391e4104fe2312eea25b4cd31
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ocaml-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 714b882a641c..e02722d7d2d6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -198,7 +198,9 @@ let
 
     fpath = callPackage ../development/ocaml-modules/fpath { };
 
-    functoria = callPackage ../development/ocaml-modules/functoria { };
+    functoria = if lib.versionOlder "4.03" ocaml.version
+      then callPackage ../development/ocaml-modules/functoria { }
+      else null;
 
     functory = callPackage ../development/ocaml-modules/functory { };
 
