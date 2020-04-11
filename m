From: "Valentin Lorentz" <progval+github@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/python-modules/limnoria/default.nix
Date: Sat, 11 Apr 2020 12:22:34 +0000
Message-ID: <84989.patch.c2a5fd19d931@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989/commits/c2a5fd19d931a72dc14ed4acf21c9247c102ccd5
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/limnoria/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 192197644c3f..6e15b2502981 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -24,12 +24,13 @@ buildPythonPackage rec {
     sha256 = "c13dd7a84eddfcf9c3068d57f3c9da90ea7c0d11688dc3f78f9265f3f093c6ea";
   };
 
-  patchPhase = ''
-    sed -i 's/version=version/version="${version}"/' setup.py
+  postPhase = ''
+    substituteInPlace setup.py \
+      --replace "version=version" 'version="${version}"'
 
-    # Unix's test suite assumes /bin/ls and /boot exists
-    sed -i 's|/bin/ls|ls|' plugins/Unix/test.py
-    sed -i 's|boot|bin|' plugins/Unix/test.py
+    substituteInPlace plugins/Unix/test.py \
+      --replace "/bin/ls" "ls" \
+      --replace "boot" "bin"
   '';
 
   checkInputs = [
