From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] x11idle: use symbolic reference, clean up style
Date: Mon, 26 Feb 2018 15:50:08 +0000
Message-ID: <35676.patch.f3cba3711348@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676/commits/f3cba371134822d6dbd72d17dfeff2a7cb622890
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 1c1c5abb5c26..94ad470cb38c 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -1,12 +1,14 @@
 { stdenv, xlibs, fetchgit, libXScrnSaver, libX11 }:
 
-stdenv.mkDerivation {
-  name = "x11idle-unstable-2018-06-16";
+stdenv.mkDerivation rec {
+
+  version = "9.1.9";
+  name = "x11idle-org-${version}";
 
   src = fetchgit {
     url = "https://code.orgmode.org/bzg/org-mode.git";
-    rev = "54abd0f0ead0c98206eb551f639bc3cc727b71b2";
-    sha256 = "08fc8r0krk5awb121a0x3azqx2az6xnbs0yj74d25fja0n2ap7q8";
+    rev = "release-${version}";
+    sha256 = "0wly0nyd8qmchrjfx9079iipav8784kszagp5j3z06b9768cp8jr";
     fetchSubmodules = true;
   };
 
