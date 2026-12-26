From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-drawio-filter: fix diagram export in the Darwin example test
Date: Sat, 26 Dec 2026 12:42:09 +0000
Message-ID: <607626.patch.41f5d168e51e@nixpkgs.nixlore.dev>
In-Reply-To: <607626@nixpkgs.nixlore.dev>
References: <607626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607626/commits/41f5d168e51e84bb2de7bbec4c5c9d779631b365
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-drawio-filter/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
index dad4b5e784be..01ffde935a0b 100644
--- a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
+++ b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   drawio-headless,
@@ -41,7 +42,15 @@ let
       in
       runCommand "$pandoc-drawio-filter-example-doc.pdf" env ''
         cp -r ${src}/example/* .
+        ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+          # Electron needs a writable user data directory and cannot start
+          # its renderer sandbox under the Darwin build user.
+          export CFFIXED_USER_HOME="$TMPDIR"
+          export ELECTRON_DISABLE_SANDBOX=1
+        ''}
         pandoc -F pandoc-drawio example.md -T pdf -o $out
+        # Pandoc can substitute the alt text if the export failed.
+        test -s example.pdf
       '';
 
     meta = {
