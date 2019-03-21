From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: cross compile support
Date: Thu, 21 Mar 2019 14:13:48 +0000
Message-ID: <58042.patch.ded4e095dc02@nixpkgs.nixlore.dev>
In-Reply-To: <58042@nixpkgs.nixlore.dev>
References: <58042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58042/commits/ded4e095dc0210154889f64a38998ea427697aa5
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/erlang/generic-builder.nix       | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index bc0b728ecce4..e7c1a341856b 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -4,6 +4,7 @@
 , unixODBC ? null # odbcSupport
 , libGLU_combined ? null, wxGTK ? null, wxmac ? null, xorg ? null # wxSupport
 , withSystemd ? stdenv.isLinux, systemd # systemd support in epmd
+, buildPackages
 }:
 
 { baseName ? "erlang"
@@ -41,6 +42,8 @@ let
   inherit (stdenv.lib) optional optionals optionalAttrs optionalString;
   wxPackages2 = if stdenv.isDarwin then [ wxmac ] else wxPackages;
 
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
+
 in stdenv.mkDerivation ({
   name = "${baseName}-${version}"
     + optionalString javacSupport "-javac"
@@ -48,7 +51,15 @@ in stdenv.mkDerivation ({
 
   inherit src version;
 
-  nativeBuildInputs = [ autoreconfHook makeWrapper perl gnum4 libxslt libxml2 ];
+  nativeBuildInputs = [
+    buildPackages.autoreconfHook
+    buildPackages.makeWrapper
+    buildPackages.perl
+    buildPackages.gnum4
+    buildPackages.libxslt
+    buildPackages.libxml2
+  ]
+    ++ optional isCross buildPackages.erlang;
 
   buildInputs = [ ncurses openssl ]
     ++ optionals wxSupport wxPackages2
@@ -83,7 +94,7 @@ in stdenv.mkDerivation ({
     ++ optional enableThreads "--enable-threads"
     ++ optional enableSmpSupport "--enable-smp-support"
     ++ optional enableKernelPoll "--enable-kernel-poll"
-    ++ optional enableHipe "--enable-hipe"
+    ++ optional (enableHipe && !isCross) "--enable-hipe"
     ++ optional javacSupport "--with-javac"
     ++ optional odbcSupport "--with-odbc=${unixODBC}"
     ++ optional wxSupport "--enable-wx"
