From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gawk: Fix cross compiling. Note that this does not trigger rebuild for native builds.
Date: Wed, 28 Jan 2015 23:20:31 +0000
Message-ID: <6040.patch.6837efe3bb20@nixpkgs.nixlore.dev>
In-Reply-To: <6040@nixpkgs.nixlore.dev>
References: <6040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6040/commits/6837efe3bb2056810a80575befbbaf22e56dec25
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index ba110640b31f..7a14df63ff71 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -8,6 +8,16 @@ stdenv.mkDerivation rec {
     sha256 = "0hin2hswbbd6kd6i4zzvgciwpl5fba8d2s524z8y5qagyz3x010q";
   };
 
+  # Fix cross compile (stolen from Gentoo).
+  # Not needed for 4.1.1.
+  crossAttrs = {
+    preConfigure = ''
+      sed -i \
+        -e '/check-recursive all-recursive: check-for-shared-lib-support/d' \
+        extension/Makefile.in
+    '';
+  };
+
   doCheck = !stdenv.isCygwin; # XXX: `test-dup2' segfaults on Cygwin 6.1
 
   buildInputs = [ libsigsegv ]
