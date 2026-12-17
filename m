From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dropbear: 2026.91 -> 2026.92
Date: Thu, 17 Dec 2026 16:32:42 +0000
Message-ID: <603832.patch.928733a46517@nixpkgs.nixlore.dev>
In-Reply-To: <603832@nixpkgs.nixlore.dev>
References: <603832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603832/commits/928733a46517559477b03488210ec3046d87621d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/mkj/dropbear/compare/DROPBEAR_2026.91...DROPBEAR_2026.92
* changelog: https://github.com/mkj/dropbear/releases/tag/DROPBEAR_2026.92
* change src to github
* update meta attributes

Supercedes: #539120
(cherry picked from commit e679aa51d59165113754d5658673cead14efc6a8)
---
 pkgs/by-name/dr/dropbear/package.nix | 55 ++++++++++++++++++----------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index 2474bc2e0fb9..c0bc1d7333a8 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   zlib,
   libxcrypt,
   enableSCP ? false,
@@ -15,18 +15,24 @@ let
     SFTPSERVER_PATH = sftpPath;
     DROPBEAR_PATH_SSH_PROGRAM = "${placeholder "out"}/bin/dbclient";
   };
-
 in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "dropbear";
-  version = "2026.91";
+  version = "2026.92";
 
-  src = fetchurl {
-    url = "https://matt.ucc.asn.au/dropbear/releases/dropbear-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-3vqSRHWr9rwedKvAAXPka/3IBL1Hyq+hT1pO8Mx22jQ=";
+  src = fetchFromGitHub {
+    owner = "mkj";
+    repo = "dropbear";
+    tag = "DROPBEAR_${finalAttrs.version}";
+    hash = "sha256-xXjKWj6tMW/Qlq4DttxKAqOwsER2QEeb1Qw3Gllu2QQ=";
   };
 
+  patches = [
+    # Allow sessions to inherit the PATH from the parent dropbear.
+    # Otherwise they only get the usual /bin:/usr/bin kind of PATH
+    ./pass-path.patch
+  ];
+
   env.CFLAGS = lib.pipe (lib.attrNames dflags) [
     (map (name: "-D${name}=\\\"${dflags.${name}}\\\""))
     (lib.concatStringsSep " ")
@@ -55,27 +61,36 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  postInstall = lib.optionalString enableSCP ''
-    ln -rs $out/bin/scp $out/bin/dbscp
-  '';
-
-  patches = [
-    # Allow sessions to inherit the PATH from the parent dropbear.
-    # Otherwise they only get the usual /bin:/usr/bin kind of PATH
-    ./pass-path.patch
-  ];
-
   buildInputs = [
     zlib
     libxcrypt
   ];
 
+  postInstall = lib.optionalString enableSCP ''
+    ln -rs $out/bin/scp $out/bin/dbscp
+  '';
+
   meta = {
-    description = "Small footprint implementation of the SSH 2 protocol";
+    description = "Small memory footprint ssh server/client suitable for memory-constrained environments";
+    longDescription = ''
+      Dropbear is particularly useful for "embedded"-type Linux (or other Unix) systems, such as wireless routers.
+
+      ## Features
+
+      * Implements X11 forwarding, and authentication-agent forwarding for OpenSSH clients
+      * Can run from inetd or standalone
+      * Compatible with OpenSSH ~/.ssh/authorized_keys public key authentication
+      * Multi-hop mode uses SSH TCP forwarding to tunnel through multiple SSH hosts in a single command:
+
+      ```shell
+      dbclient user1@hop1,user2@hop2,destination
+      ```
+    '';
     homepage = "https://matt.ucc.asn.au/dropbear/dropbear.html";
-    changelog = "https://github.com/mkj/dropbear/raw/DROPBEAR_${finalAttrs.version}/CHANGES";
+    changelog = "https://github.com/mkj/dropbear/releases/tag/DROPBEAR_${finalAttrs.version}";
+    downloadPage = "https://matt.ucc.asn.au/dropbear/releases";
     license = lib.licenses.mit;
-    maintainers = [ ];
     platforms = lib.platforms.linux;
+    maintainers = [ ];
   };
 })
