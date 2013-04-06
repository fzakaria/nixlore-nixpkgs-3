From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] amdappsdk: fix x86 once again
Date: Sat, 06 Apr 2013 16:42:37 +0000
Message-ID: <452.patch.0d7510a39895@nixpkgs.nixlore.dev>
In-Reply-To: <452@nixpkgs.nixlore.dev>
References: <452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452/commits/0d7510a398950c1988a23ddd7ce7591b6646a15e
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdapp-sdk/2.6.nix | 4 ++--
 pkgs/development/misc/amdapp-sdk/2.7.nix | 4 ++--
 pkgs/development/misc/amdapp-sdk/2.8.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/misc/amdapp-sdk/2.6.nix b/pkgs/development/misc/amdapp-sdk/2.6.nix
index bff5767a4caa..b11d72ff6606 100644
--- a/pkgs/development/misc/amdapp-sdk/2.6.nix
+++ b/pkgs/development/misc/amdapp-sdk/2.6.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
   # patches = [ ./01-remove-aparapi-samples.patch ];
 
   patchFlags = "-p0";
-  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi xorg.libXxf86vm ];
   propagatedBuildInputs = [ stdenv.gcc ];
-  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi -lXxf86vm";
   doCheck = false;
 
   unpackPhase = ''
diff --git a/pkgs/development/misc/amdapp-sdk/2.7.nix b/pkgs/development/misc/amdapp-sdk/2.7.nix
index 24f3fcfd6c5b..a78d870241fe 100644
--- a/pkgs/development/misc/amdapp-sdk/2.7.nix
+++ b/pkgs/development/misc/amdapp-sdk/2.7.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
   #patches = [ ./01-remove-aparapi-samples.patch ];
 
   patchFlags = "-p0";
-  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi xorg.libXxf86vm ];
   propagatedBuildInputs = [ stdenv.gcc ];
-  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi -lXxf86vm";
   doCheck = false;
 
   unpackPhase = ''
diff --git a/pkgs/development/misc/amdapp-sdk/2.8.nix b/pkgs/development/misc/amdapp-sdk/2.8.nix
index a0b9748a7266..bad3683df201 100644
--- a/pkgs/development/misc/amdapp-sdk/2.8.nix
+++ b/pkgs/development/misc/amdapp-sdk/2.8.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
   patches = [ ./01-remove-aparapi-samples.patch ];
 
   patchFlags = "-p0";
-  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi xorg.libXxf86vm ];
   propagatedBuildInputs = [ stdenv.gcc ];
-  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi -lXxf86vm";
   doCheck = false;
 
   unpackPhase = ''
