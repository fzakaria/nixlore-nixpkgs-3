From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] python3Packages.datasets: 5.1.0 -> 5.2.0
Date: Fri, 25 Dec 2026 17:39:08 +0000
Message-ID: <607317.patch.ebb8a37d15b8@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/ebb8a37d15b8ca7e6c712ce9eea9f26e09c3e86c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173908.yMV-7BMUStX77o11y7MgNO4VxRWxzewi8KWapDXnHKE@z>

Diff: https://github.com/huggingface/datasets/compare/5.1.0...5.2.0

Changelog: https://github.com/huggingface/datasets/releases/tag/5.2.0

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/datasets/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 9c2b31cd9425..adc0cef71e19 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -12,6 +12,7 @@
   huggingface-hub,
   multiprocess,
   numpy,
+  packaging,
   pandas,
   pyarrow,
   pyyaml,
@@ -20,14 +21,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "datasets";
-  version = "5.1.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datasets";
     tag = finalAttrs.version;
-    hash = "sha256-lQL9DeEU5FdPQESO7kwsV9zl8UHwweFKeFhp1587EYc=";
+    hash = "sha256-Qv6pFttmxfpgAfZky+dAjpZgHZLr1n1ySdrWEQnVqgM=";
   };
 
   build-system = [
@@ -41,13 +42,13 @@ buildPythonPackage (finalAttrs: {
     huggingface-hub
     multiprocess
     numpy
+    packaging
     pandas
     pyarrow
     pyyaml
     tqdm
     xxhash
-  ]
-  ++ fsspec.optional-dependencies.http;
+  ];
 
   # Tests require pervasive internet access
   doCheck = false;
