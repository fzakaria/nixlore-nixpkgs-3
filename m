From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update q-text-as-data to 3.1.6
Date: Sun, 27 Dec 2026 13:16:51 +0000
Message-ID: <608045.patch.4f9c2f1d3253@nixpkgs.nixlore.dev>
In-Reply-To: <608045@nixpkgs.nixlore.dev>
References: <608045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608045/commits/4f9c2f1d32536f916118f2026c1e5c855bd60fd3
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix metadata
---
 pkgs/by-name/q-/q-text-as-data/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/q-/q-text-as-data/package.nix b/pkgs/by-name/q-/q-text-as-data/package.nix
index 93b9dd4d2af3..a12d150ab777 100644
--- a/pkgs/by-name/q-/q-text-as-data/package.nix
+++ b/pkgs/by-name/q-/q-text-as-data/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "q-text-as-data";
-  version = "2.0.19";
+  version = "3.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "harelba";
     repo = "q";
-    rev = finalAttrs.version;
-    sha256 = "18cwyfjgxxavclyd08bmb943c8bvzp1gnqp4klkq5xlgqwivr4sv";
+    rev = "v" + finalAttrs.version;
+    sha256 = "sha256-hjVDGNclGrQrjp5olORACMeSn0zXD2Rp4AgbNg/+Mik=";
   };
 
   build-system = with python3Packages; [
@@ -27,11 +27,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   doCheck = false;
 
   patchPhase = ''
-    # remove broken symlink
-    rm bin/qtextasdata.py
-
     # not considered good practice pinning in install_requires
-    substituteInPlace setup.py --replace-fail 'six==' 'six>='
+    # rename package name to what we use
+    substituteInPlace setup.py \
+      --replace-fail 'six==' 'six>=' \
+      --replace-fail "name='q'" "name='q-text-as-data'"
   '';
 
   meta = {
