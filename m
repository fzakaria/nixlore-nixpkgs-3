From: "step21" <step21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] NixOS/nixpkgs: updated virtualbox documentation
Date: Fri, 18 Jan 2019 03:47:23 +0000
Message-ID: <54247.patch.cc4c5a1304bd@nixpkgs.nixlore.dev>
In-Reply-To: <54247@nixpkgs.nixlore.dev>
References: <54247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54247/commits/cc4c5a1304bdc86aa4b9af3339bbed724a43a528
X-GitHub-Login: step21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing-virtualbox-guest.xml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.xml b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
index 37f2edce58d4..766785dfe070 100644
--- a/nixos/doc/manual/installation/installing-virtualbox-guest.xml
+++ b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
@@ -86,12 +86,13 @@
 <programlisting>
 { config, pkgs, ...} :
 {
+  security.rngd.enable = false; // otherwise vm will not boot
   ...
 
   fileSystems."/virtualboxshare" = {
     fsType = "vboxsf";
     device = "nameofthesharedfolder";
-    options = [ "rw" ];
+    options = [ "rw" "nofail" ];
   };
 }
 </programlisting>
