From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrnl: fix build
Date: Fri, 25 Dec 2026 10:42:40 +0000
Message-ID: <607181.patch.da77d3c21d8a@nixpkgs.nixlore.dev>
In-Reply-To: <607181@nixpkgs.nixlore.dev>
References: <607181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607181/commits/da77d3c21d8a9997d5bc3181381dc091d73383ca
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrnl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index b2cfefdc7203..778265810f0e 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -36,7 +36,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     rich
   ];
 
-  pythonRelaxDeps = [ "rich" ];
+  pythonRelaxDeps = [
+    "rich"
+    "python-dateutil"
+  ];
 
   nativeCheckInputs = with python3.pkgs; [
     pytest-bdd
