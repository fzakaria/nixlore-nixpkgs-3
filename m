From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-sima: migrate to pyproject
Date: Tue, 22 Dec 2026 19:26:32 +0000
Message-ID: <606081.patch.59ce3cd92967@nixpkgs.nixlore.dev>
In-Reply-To: <606081@nixpkgs.nixlore.dev>
References: <606081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606081/commits/59ce3cd929675a740b9fe12bd0c0e21120bdf270
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-sima/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-sima/package.nix b/pkgs/by-name/mp/mpd-sima/package.nix
index 5ada30334523..7265e7ca5240 100644
--- a/pkgs/by-name/mp/mpd-sima/package.nix
+++ b/pkgs/by-name/mp/mpd-sima/package.nix
@@ -10,6 +10,7 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mpd-sima";
   version = "0.18.2";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "kaliko";
@@ -18,7 +19,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-lMvM1EqS1govhv4B2hJzIg5DFQYgEr4yJJtgOQxnVlY=";
   };
 
-  format = "setuptools";
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    requests
+    python-musicpd
+  ];
 
   postPatch = ''
     sed -i '/intersphinx/d' doc/source/conf.py
@@ -30,11 +36,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   sphinxBuilders = [ "man" ];
 
-  dependencies = with python3Packages; [
-    requests
-    python-musicpd
-  ];
-
   doCheck = true;
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
