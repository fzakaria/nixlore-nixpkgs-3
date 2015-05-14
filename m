From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] bwm_ng: clang fix
Date: Thu, 14 May 2015 20:01:53 +0000
Message-ID: <7845.patch.3f6b56812cd5@nixpkgs.nixlore.dev>
In-Reply-To: <7845@nixpkgs.nixlore.dev>
References: <7845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7845/commits/3f6b56812cd5b301769c764ac79173884bdafefc
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bwm-ng/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/bwm-ng/default.nix b/pkgs/tools/networking/bwm-ng/default.nix
index 62dea1e6cd4f..6fa0c20b0acd 100644
--- a/pkgs/tools/networking/bwm-ng/default.nix
+++ b/pkgs/tools/networking/bwm-ng/default.nix
@@ -7,9 +7,12 @@ stdenv.mkDerivation rec {
     url = "http://www.gropp.org/bwm-ng/${name}.tar.gz";
     sha256 = "1pgzc8y2y73n72qvbd2g0dkbkw5h0f83k5h9id1rsck8w9c464y1";
   };
-  
+
   buildInputs = [ ncurses ];
 
+  # This code uses inline in the gnu89 sense: see http://clang.llvm.org/compatibility.html#inline
+  NIX_CFLAGS_COMPILE = if stdenv.cc.isClang then "-std=gnu89" else null;
+
   meta = with stdenv.lib; {
     description = "A small and simple console-based live network and disk io bandwidth monitor";
     homepage = "http://www.gropp.org/?id=projects&sub=bwm-ng";
