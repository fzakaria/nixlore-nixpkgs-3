From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fix input propagation on security-tool
Date: Mon, 22 Jun 2015 03:38:21 +0000
Message-ID: <8453.patch.7851df445415@nixpkgs.nixlore.dev>
In-Reply-To: <8453@nixpkgs.nixlore.dev>
References: <8453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8453/commits/7851df44541588c8b089b863b6cd1239ed41e2aa
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/security-tool/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/security-tool/default.nix b/pkgs/os-specific/darwin/security-tool/default.nix
index ac495b63c0af..e1e51e6a7c9e 100644
--- a/pkgs/os-specific/darwin/security-tool/default.nix
+++ b/pkgs/os-specific/darwin/security-tool/default.nix
@@ -9,8 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "0apcz4vy2z5645jhrs60wj3w27mncjjqv42h5lln36g6qs2n9113";
   };
 
-  __propagatedImpureHostDeps = import ./impure-deps.nix;
-
   patchPhase = ''
     # copied from libsecurity_generic
     ln -s ${osx_private_sdk}/System/Library/Frameworks/Security.framework/Versions/A/PrivateHeaders Security
@@ -41,10 +39,10 @@ stdenv.mkDerivation rec {
     "security_INSTALL_DIR=\$(out)/bin"
   ];
 
+  propagatedBuildInputs = [ Security PCSC Foundation ];
+
   buildInputs = [
     gnustep-make
-    Security
-    Foundation
     libsecurity_asn1
     libsecurity_utilities
     libsecurity_cdsa_utilities
