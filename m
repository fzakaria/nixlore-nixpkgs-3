From: "Se De" <Sede7473@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] colorls: add self as maintainer
Date: Mon, 25 Mar 2019 20:17:35 +0000
Message-ID: <58289.patch.4c5a34b5c4bd@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/4c5a34b5c4bd34eb239aff09f7f57fa2dbf70ed4
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/tools/misc/colorls/default.nix | 5 +++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e59cf106a75b..380432de672f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4464,6 +4464,11 @@
       fingerprint = "0EC3 FA89 EFBA B421 F82E  40B0 2567 6BCB FFAD 76B1";
     }];
   };
+  SomeDer = {
+    email = "sede7473@gmail.com";
+    github = "SomeDer";
+    name = "Some Der";
+  };
   sorki = {
     email = "srk@48.io";
     github = "sorki";
diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
index 4346dc025b44..cf6972c64a3a 100644
--- a/pkgs/tools/misc/colorls/default.nix
+++ b/pkgs/tools/misc/colorls/default.nix
@@ -56,9 +56,10 @@ buildRubyGem {
     printf '\033[0m' # no color
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A Ruby gem that colorizes the ls output with color and icons";
     homepage = https://github.com/athityakumar/colorls;
-    license = stdenv.lib.licenses.mit;
+    license = licenses.mit;
+    maintainers = with maintainers; [ SomeDer ];
   };
 }
