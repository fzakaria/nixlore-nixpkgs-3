From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeXML: init
Date: Tue, 29 Dec 2026 22:37:36 +0000
Message-ID: <609180.patch.04d1bd82e107@nixpkgs.nixlore.dev>
In-Reply-To: <609180@nixpkgs.nixlore.dev>
References: <609180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609180/commits/04d1bd82e1075719caa1c5c3f8874c8701d88877
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/data.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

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
