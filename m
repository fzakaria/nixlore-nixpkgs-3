From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] icedtea-web: remove sh extension from launchers for back compat
Date: Sat, 10 Aug 2019 15:59:50 +0000
Message-ID: <66444.patch.fc78b4120b6b@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444/commits/fc78b4120b6b847423d041e445b3b6cf54e810e2
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

icedtea-web 1.7.2 builds its launchers shell scripts with the "sh" extension,
while version 1.7.1 did not.

For backwards-compatibility, remove the extension from the executable in
postInstall.

Note that version 1.7.2 also creates a file called itw-modularjdk.args in the
bin directory. This file is referenced by the shell launchers, so we leave it
there (it's not executable anyway).
---
 pkgs/development/compilers/icedtea-web/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/icedtea-web/default.nix b/pkgs/development/compilers/icedtea-web/default.nix
index 1ac5aca15704..32321327a8df 100644
--- a/pkgs/development/compilers/icedtea-web/default.nix
+++ b/pkgs/development/compilers/icedtea-web/default.nix
@@ -32,8 +32,13 @@ stdenv.mkDerivation rec {
     ${git}/bin/git apply --verbose --exclude=ChangeLog ${cveFixes}
   '';
 
+  postInstall = ''
+    mv $out/bin/itweb-settings{.sh,}
+    mv $out/bin/javaws{.sh,}
+    mv $out/bin/policyeditor{.sh,}
+  '';
+
   preConfigure = ''
-    #patchShebangs javac.in
     configureFlagsArray+=("BIN_BASH=${bash}/bin/bash")
   '';
 
