From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sabnzbd: don't install unused files
Date: Fri, 27 Nov 2026 19:39:21 +0000
Message-ID: <594319.patch.7e2be90ff923@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/7e2be90ff923336184039c5d6348ffdad404af52
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test and build files creeped into the package.
---
 pkgs/by-name/sa/sabnzbd/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 56560bde307e..80550befee91 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -129,9 +129,11 @@ python3Packages.buildPythonApplication rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp -R * $out/
-    mkdir $out/bin
+    mkdir -p $out/bin $out/icons
+    cp -R SABnzbd.py sabnzbd email interfaces locale $out/
+    cp icons/*.svg $out/icons/
+    cp -R COPYRIGHT.txt GPL2.txt GPL3.txt LICENSE.txt licenses $out/
+
     makeWrapper ${python3Packages.python.interpreter} $out/bin/sabnzbd \
       --add-flags "$out/SABnzbd.py" \
       --set PATH ${path}
