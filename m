From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add an entry to eclipses for scala-ide
Date: Wed, 11 Mar 2015 16:44:34 +0000
Message-ID: <6760.patch.8cfef77e49a5@nixpkgs.nixlore.dev>
In-Reply-To: <6760@nixpkgs.nixlore.dev>
References: <6760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6760/commits/8cfef77e49a54ed936253655724bcb22401da69d
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 0251eaa53158..cbab1652ca01 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -271,4 +271,19 @@ in {
     };
   };
 
+  scala_ide = buildEclipse {
+    name = "scala-ide";
+    description = "Scala IDE for Eclipse";
+    sources = {
+      "x86_64-linux" = fetchurl {
+          url = http://downloads.typesafe.com/scalaide-pack/4.0.0.vfinal-luna-211-20150305/scala-SDK-4.0.0-vfinal-2.11-linux.gtk.x86_64.tar.gz;
+          sha256 = "b65c5e8160e72c8389537e9e427138e6daa2065f9df3a943a86e40dd1543dd83";
+        };
+      "i686-linux" = fetchurl {
+          url = http://downloads.typesafe.com/scalaide-pack/4.0.0.vfinal-luna-211-20150305/scala-SDK-4.0.0-vfinal-2.11-linux.gtk.x86.tar.gz;
+          sha256 = "f422aea5903c97d212264a5a43c6ebc638aecbd4ce5e6078d92618725bc5d31e";
+        };
+    };
+  };
+
 }
