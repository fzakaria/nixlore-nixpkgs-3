From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.tcl: Allow cross-compilation
Date: Fri, 04 Jan 2019 23:07:21 +0000
Message-ID: <53427.patch.3a947a9e5fd2@nixpkgs.nixlore.dev>
In-Reply-To: <53427@nixpkgs.nixlore.dev>
References: <53427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53427/commits/3a947a9e5fd20671ee002f2b2811a2287308a595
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
