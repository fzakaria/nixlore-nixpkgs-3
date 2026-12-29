From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] writers.writeXML: init
Date: Tue, 29 Dec 2026 22:37:37 +0000
Message-ID: <609180.patch.0d09b2790ca8@nixpkgs.nixlore.dev>
In-Reply-To: <609180@nixpkgs.nixlore.dev>
References: <609180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609180/commits/0d09b2790ca8baac11a05765f0def4b087e9f622
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/data.nix | 11 +++++++++++
 pkgs/build-support/writers/test.nix |  9 +++++++++
 2 files changed, 20 insertions(+)

diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix
index 66d201f5a6b2..de8e177be30e 100644
--- a/pkgs/build-support/writers/data.nix
+++ b/pkgs/build-support/writers/data.nix
@@ -48,4 +48,15 @@ in
     ```
   */
   writeYAML = (pkgs.formats.yaml { }).generate;
+
+  /**
+    Writes the content to an XML file.
+
+    # Example
+
+    ```nix
+    writeXML "data.xml" { hello = "world"; }
+    ```
+  */
+  writeXML = (pkgs.formats.xml { }).generate;
 }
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
