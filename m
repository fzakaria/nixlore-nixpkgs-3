From: "Robert Djubek" <envy1988@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: fix hplipWithPlugin
Date: Sun, 19 Jan 2020 12:41:22 +0000
Message-ID: <78023.patch.002b38a71d72@nixpkgs.nixlore.dev>
In-Reply-To: <78023@nixpkgs.nixlore.dev>
References: <78023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78023/commits/002b38a71d722ae6cc1517569533c9243a6a2a50
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent version bump to 3.19.12 does not have a corresponding plugin version
This fixes it so hplipWithPlugin will install 3.19.6 instead
---
 pkgs/misc/drivers/hplip/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index a7e080ebce29..8a86ae44f164 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -12,11 +12,18 @@
 let
 
   name = "hplip-${version}";
-  version = "3.19.12";
+  # 2020-01-19 - plugin for 3.19.12 does not exist at this time -- kiwi
+  # There is a long running issue where the plugin is not released with new versions so this happens often
+  # https://bugs.launchpad.net/hplip/+bug/1644932
+  version = if withPlugin
+    then "3.19.6"
+    else "3.19.12";
 
   src = fetchurl {
     url = "mirror://sourceforge/hplip/${name}.tar.gz";
-    sha256 = "0mdj0sqgfxjqa550adiw1gn4z9n6wcvn55slivgf0ndn5x89iwxp";
+    sha256 = if withPlugin
+      then "0vfnc6pg7wzs68qn5mlk3cyl969d8n55bydgydq2wzfikvpfvnpw"
+      else "0mdj0sqgfxjqa550adiw1gn4z9n6wcvn55slivgf0ndn5x89iwxp";
   };
 
   plugin = fetchurl {
