From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] darwin.xnu: install os/log.h header
Date: Wed, 02 Jan 2019 19:44:02 +0000
Message-ID: <53230.patch.ec2097480b9d@nixpkgs.nixlore.dev>
In-Reply-To: <53230@nixpkgs.nixlore.dev>
References: <53230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53230/commits/ec2097480b9d5cca8422190e663ff9bf6bbbd558
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be missing in the latest xnu updates. Not sure why the
Makefile is not installing it correctly. A simple install command will
get it for us though.
---
 .../os-specific/darwin/apple-source-releases/xnu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
index aaa3a1ebe327..d5f95afbe63a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
@@ -41,7 +41,7 @@ appleDerivation ({
   '';
 
   PLATFORM = "MacOSX";
-  SDKVERSION = "10.11";
+  SDKVERSION = "10.12";
   CC = "cc";
   CXX = "c++";
   MIG = "mig";
@@ -67,7 +67,7 @@ appleDerivation ({
     cat > sdk/usr/local/libexec/availability.pl <<EOF
       #!$SHELL
       if [ "\$1" == "--macosx" ]; then
-        echo 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 10.10 10.11
+        echo 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 10.10 10.11 10.12 10.13 10.14
       elif [ "\$1" == "--ios" ]; then
         echo 2.0 2.1 2.2 3.0 3.1 3.2 4.0 4.1 4.2 4.3 5.0 5.1 6.0 6.1 7.0 8.0 9.0
       fi
@@ -92,6 +92,7 @@ appleDerivation ({
     # TODO: figure out why I need to do this
     cp libsyscall/wrappers/*.h $out/include
     install -D libsyscall/os/tsd.h $out/include/os/tsd.h
+    install -D libkern/os/log.h $out/include/os/log.h
     cp EXTERNAL_HEADERS/AssertMacros.h $out/include
     cp EXTERNAL_HEADERS/Availability*.h $out/System/Library/Frameworks/Kernel.framework/Versions/A/Headers/
     cp -r EXTERNAL_HEADERS/corecrypto $out/include
