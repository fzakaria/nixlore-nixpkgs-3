From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Changes from code review
Date: Wed, 25 Mar 2020 02:07:18 +0000
Message-ID: <83336.patch.0901e02d8c77@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336/commits/0901e02d8c770bf55854e60f15bd4dfb10c663af
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 12 ++++++------
 pkgs/applications/misc/fitnesstrax/default.nix |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b2db14162aca..7a8683091230 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6537,6 +6537,12 @@
     githubId = 2347889;
     name = "Sauyon Lee";
   };
+  savannidgerinel = {
+    email = "savanni@luminescent-dreams.com";
+    github = "savannidgerinel";
+    githubId = 8534888;
+    name = "Savanni D'Gerinel";
+  };
   sb0 = {
     email = "sb@m-labs.hk";
     github = "sbourdeauducq";
@@ -8327,12 +8333,6 @@
     githubId = 474343;
     name = "Xavier Zwirtz";
   };
-  savannidgerinel = {
-    email = "savanni@luminescent-dreams.com";
-    github = "savannidgerinel";
-    githubId = 8534888;
-    name = "Savanni D'Gerinel";
-  };
 }
 
 
diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index f05e85bb7412..6a5214adca85 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -6,7 +6,7 @@
 , gnome2
 , cairo
 , glib
-, gdk_pixbuf
+, gdk-pixbuf
 , gtkd
 , gtk3
 , wrapGAppsHook
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     gnome2.pango
     cairo
     glib
-    gdk_pixbuf
+    gdk-pixbuf
     gtkd
     gtk3
   ];
@@ -46,6 +46,6 @@ rustPlatform.buildRustPackage rec {
     description = "Privacy-first fitness tracking";
     homepage = "https://github.com/luminescent-dreams/fitnesstrax";
     license = licenses.bsd3;
-    maintainers = [ "savanni@luminescent-dreams.com" ];
+    maintainers = [ mantainers.savannidgerinel ];
   };
 }
