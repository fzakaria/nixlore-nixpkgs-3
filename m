From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flannel: 0.5.5 -> 0.6.2
Date: Tue, 27 Sep 2016 20:57:41 +0000
Message-ID: <19016.patch.eb1377ba304f@nixpkgs.nixlore.dev>
In-Reply-To: <19016@nixpkgs.nixlore.dev>
References: <19016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19016/commits/eb1377ba304f22dc7bb105b456bd685fd937b18f
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/flannel/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
index 2eea08b92383..732051d8ec78 100644
--- a/pkgs/tools/networking/flannel/default.nix
+++ b/pkgs/tools/networking/flannel/default.nix
@@ -1,8 +1,10 @@
 { stdenv, lib, buildGoPackage, fetchFromGitHub }:
 
+with lib;
+
 buildGoPackage rec {
   name = "flannel-${version}";
-  version = "0.5.5";
+  version = "0.6.2";
   rev = "v${version}";
 
   goPackagePath = "github.com/coreos/flannel";
@@ -13,6 +15,14 @@ buildGoPackage rec {
     inherit rev;
     owner = "coreos";
     repo = "flannel";
-    sha256 = "19nrilcc41411rag2qm22vdna4kpqm933ry9m82wkd7sqzb50fpw";
+    sha256 = "03l0zyv9ajda70zw7jgwlmilw26h849jbb9f4slbycphhvbmpvb9";
+  };
+
+  meta = {
+    description = "Network fabric for containers, designed for Kubernetes";
+    license = licenses.asl20;
+    homepage = https://github.com/coreos/flannel;
+    maintainers = with maintainers; [offline];
+    platforms = with platforms; linux;
   };
 }
