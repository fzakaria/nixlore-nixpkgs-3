From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ssdeep: only run patchelf on linux
Date: Sat, 31 Oct 2015 10:19:46 +0000
Message-ID: <10741.patch.7b01b7805a74@nixpkgs.nixlore.dev>
In-Reply-To: <10741@nixpkgs.nixlore.dev>
References: <10741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10741/commits/7b01b7805a745eec8e5e4242be419d8fc25f90da
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ssdeep/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ssdeep/default.nix b/pkgs/tools/security/ssdeep/default.nix
index a17fc36b013c..4f2cf551816b 100644
--- a/pkgs/tools/security/ssdeep/default.nix
+++ b/pkgs/tools/security/ssdeep/default.nix
@@ -9,9 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "1igqy0j7jrklb8fdlrm6ald4cyl1fda5ipfl8crzyl6bax2ajk3f";
   };
 
+  buildInputs = stdenv.lib.optional (!stdenv.isDarwin) [ patchelf ];
+
   # For some reason (probably a build system bug), the binary isn't
   # properly linked to $out/lib to find libfuzzy.so
-  postFixup = ''
+  postFixup = stdenv.lib.optionalString (!stdenv.isDarwin) ''
     rp=$(patchelf --print-rpath $out/bin/ssdeep)
     patchelf --set-rpath $rp:$out/lib $out/bin/ssdeep
   '';
