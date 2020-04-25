From: "Amanjeev Sethi" <aj@amanjeev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] saving
Date: Sat, 25 Apr 2020 18:57:27 +0000
Message-ID: <86020.patch.55e48dd7ddc7@nixpkgs.nixlore.dev>
In-Reply-To: <86020@nixpkgs.nixlore.dev>
References: <86020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86020/commits/55e48dd7ddc704548f7eee44e1c63f5698697c5f
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 83dff4a4f29e..f37ab945465a 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -78,6 +78,19 @@ let
       '';
     });
 
+  buildJetBrainsToolbox = { name, version, src, license, description, wmClass, ... }:
+    (mkJetBrainsProduct {
+      inherit name version src wmClass jdk;
+      product = "Toolbox App";
+      meta = with stdenv.lib; {
+        homepage = "https://www.jetbrains.com/toolbox-app/";
+        inherit description license;
+        longDescription = "Manage your tools the easy way";
+        maintainers = with maintainers; [ loskutov ];
+        platforms = platforms.linux;
+      };
+    });
+
   buildDataGrip = { name, version, src, license, description, wmClass, ... }:
     (mkJetBrainsProduct {
       inherit name version src wmClass jdk;
@@ -261,6 +274,20 @@ in
     update-channel = "CLion RELEASE"; # channel's id as in http://www.jetbrains.com/updates/updates.xml
   };
 
+  toolbox = buildJetBrainsToolbox rec {
+    # https://download.jetbrains.com/toolbox/jetbrains-toolbox-1.17.6802.tar.gz
+    name = "jetbrains-toolbox-${version}";
+    version = "1.17.6802";
+    description = "Manage your tools the easy way";
+    license = stdenv.lib.licenses.unfree;
+    src = fetchurl {
+      url = "https://download.jetbrains.com/toolbox/${name}.tar.gz";
+      sha256 = "65a7e446c339de361bf713880b2fb3953de8adeb95a10c9bb4100fcbb249cdf2"; 
+    };
+    wmClass = "jetbrains-toolbox";
+    update-channel = "Jetbrains Toolbox App RELEASE";
+  };
+
   datagrip = buildDataGrip rec {
     name = "datagrip-${version}";
     version = "2019.3.2"; /* updated by script */
