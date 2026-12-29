From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] writers.writeXML: init
Date: Tue, 29 Dec 2026 22:37:38 +0000
Message-ID: <609180.patch.443037ebdfb1@nixpkgs.nixlore.dev>
In-Reply-To: <609180@nixpkgs.nixlore.dev>
References: <609180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609180/commits/443037ebdfb1cd07da00c36a1123c2883431e73c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229223738.iECXKKnw5MjPhPIa9Pb8JHfIHUUh7E5TStx_KRkXkkk@z>

---
 pkgs/build-support/writers/test.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 894be508c660..89ced8ee0834 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -54,6 +54,7 @@ let
     writeRustBin
     writeText
     writeTOML
+    writeXML
     writeYAML
     ;
 
@@ -553,6 +554,14 @@ recurseIntoAttrs {
         hello: world
       '';
     };
+
+    xml = expectDataEqual {
+      file = writeXML "data.xml" { hello = "world"; };
+      expected = ''
+        <?xml version="1.0" encoding="utf-8"?>
+        <hello>world</hello>
+      '';
+    };
   };
 
   wrapping = recurseIntoAttrs {
