From: "Joakim Pettersvold" <joakimpokemeg@hotmail.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eclipse: fixed incorrect version Changed entry eclipse-java-48 to eclipse-java-49 to match the files represented inside the entry. Added eclipse-java entry pointing to latest version (eclipse-java-49)
Date: Sun, 14 Oct 2018 12:07:52 +0000
Message-ID: <48395.patch.d767a345d81e@nixpkgs.nixlore.dev>
In-Reply-To: <48395@nixpkgs.nixlore.dev>
References: <48395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48395/commits/d767a345d81e51ed6f68e35d6d2e6ff9cb251d1f
X-GitHub-Login: joakim1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/default.nix | 25 ++++---------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 81a8a06042df..befa9c181d69 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -229,27 +229,12 @@ rec {
   eclipse_sdk_37 = eclipse-sdk-37; # backward compatibility, added 2016-01-30
   
   ### Eclipse Java
+
+  eclipse-java = eclipse-java-49;
   
-  eclipse-java-47 = buildEclipse {
-    name = "eclipse-java-4.7.0";
-    description = "Eclipse IDE for Java Developers, Oxygen release";
-    src =
-      if stdenv.system == "x86_64-linux" then
-        fetchurl {
-          url = http://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/technology/epp/downloads/release/oxygen/3a/eclipse-java-oxygen-3a-linux-gtk-x86_64.tar.gz;
-          sha512 = "6333edb4556667d9606fc045032bafd8c54c21c056e03fd7e9fdb942d8da5cd183976ddbaff2383b5fe6d0da4f34a1caf5bfb9343f14e9069049c5b680895a21";
-        }
-      else if stdenv.system == "i686-linux" then
-        fetchurl {
-          url = http://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/technology/epp/downloads/release/oxygen/3a/eclipse-java-oxygen-3a-linux-gtk.tar.gz;
-          sha512 = "aec907057873671809dccad5d520fdcc3a5685a8607a57f413972bbd68f95614a2ea3787005b3d05162440690dab44a755fdcdd02b027a4d9d36b3f499e34a10";
-        }
-      else throw "Unsupported system: ${stdenv.system}";
-  };
-  
-  eclipse-java-48 = buildEclipse {
-    name = "eclipse-java-4.8.0";
-    description = "Eclipse IDE for Java Developers, Oxygen release";
+  eclipse-java-49 = buildEclipse {
+    name = "eclipse-java-4.9.0";
+    description = "Eclipse IDE for Java Developers";
     src =
       if stdenv.system == "x86_64-linux" then
         fetchurl {
