From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/80] pkgs.tcl: Allow cross-compilation
Date: Thu, 23 May 2019 20:55:04 +0000
Message-ID: <61972.patch.4e6180c4fbe9@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/4e6180c4fbe946960faf328978d479f082fa22d7
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index a472ccaafbf2..fa5945199fc6 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
 
   setOutputFlags = false;
 
+  # These defines are needed for cross-compiling. See https://groups.google.com/forum/#!topic/comp.lang.tcl/P56Gge5_3Z8
+  ac_cv_func_strtod = if stdenv.hostPlatform.config != stdenv.buildPlatform.config then "yes" else null;
+  tcl_cv_strtod_buggy = if stdenv.hostPlatform.config != stdenv.buildPlatform.config then "1" else null;
+
   preConfigure = ''
     # Note: using $out instead of $man to prevent a runtime dependency on $man.
     configureFlagsArray+=(--mandir=$out/share/man --enable-man-symlinks)
