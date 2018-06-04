From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] znc test files
Date: Mon, 04 Jun 2018 22:57:05 +0000
Message-ID: <41467.patch.1bc17f62dde4@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/1bc17f62dde432e4095afc39d44c910140db9601
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 build.nix  |  3 +++
 config.nix | 11 ++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 build.nix

diff --git a/build.nix b/build.nix
new file mode 100644
index 000000000000..1123f4f29c71
--- /dev/null
+++ b/build.nix
@@ -0,0 +1,3 @@
+import ./nixos {
+  configuration = ./config.nix;
+}
diff --git a/config.nix b/config.nix
index acf2b54ed820..34b44ed05b3b 100644
--- a/config.nix
+++ b/config.nix
@@ -1,4 +1,4 @@
-{ pkgs, options, ... }: {
+{ pkgs, options, lib, ... }: with lib; {
   imports = [
     ./nixos/modules/profiles/minimal.nix
   ];
@@ -10,6 +10,7 @@
   users.users.root.password = "root";
   services.znc = {
     enable = true;
+
     mutable = false;
     confOptions.passBlock = ''
       <Pass password>
@@ -18,5 +19,13 @@
         Salt = l5Xryew4g*!oa(ECfX2o
       </Pass>
     '';
+    confOptions.networks = {
+      freenode = {
+        server = "chat.freenode.net";
+        port = 6697;
+        useSSL = true;
+        modules = [ "simple_away" ];
+      };
+    };
   };
 }
