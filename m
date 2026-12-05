From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.anthropic_1: init at 1.17.0
Date: Sat, 05 Dec 2026 20:42:41 +0000
Message-ID: <598095.patch.8c8194d61ea5@nixpkgs.nixlore.dev>
In-Reply-To: <598095@nixpkgs.nixlore.dev>
References: <598095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598095/commits/8c8194d61ea5c256b27bfcececbf9775b40d8b70
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b1c21a9dd1e..2f386c64fc98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1203,6 +1203,22 @@ self: super: with self; {
 
   anthropic = callPackage ../development/python-modules/anthropic { };
 
+  anthropic_1 = anthropic.overrideAttrs (prev: {
+    version = "1.17.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "anthropics";
+      repo = "anthropic-sdk-python";
+      tag = "v1.17.0";
+      hash = "sha256-A4MOxZKCsc9LFiVDH1pL6ejDchOopJ4jHQiZQAwfbVU=";
+    };
+    disabledTests =
+      prev.disabledTests
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # error while attempting to bind on address ('127.0.0.1', 0): [errno 1] operation not permitted
+        "test_async_dropped_stream"
+      ];
+  });
+
   antlr4-python3-runtime = callPackage ../development/python-modules/antlr4-python3-runtime {
     inherit (pkgs) antlr4;
   };
