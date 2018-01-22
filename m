From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scanmem: 0.16 -> 0.17
Date: Mon, 22 Jan 2018 18:20:42 +0000
Message-ID: <34154.patch.4361cc5ffa17@nixpkgs.nixlore.dev>
In-Reply-To: <34154@nixpkgs.nixlore.dev>
References: <34154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34154/commits/4361cc5ffa17d6b525b426aef49ed43632cfa891
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/scanmem/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/scanmem/default.nix b/pkgs/tools/misc/scanmem/default.nix
index 132012de1230..bd760adecf75 100644
--- a/pkgs/tools/misc/scanmem/default.nix
+++ b/pkgs/tools/misc/scanmem/default.nix
@@ -1,26 +1,26 @@
 { stdenv, autoconf, automake, intltool, libtool, fetchFromGitHub, readline }:
 
 stdenv.mkDerivation rec {
-  version = "0.16";
+  version = "0.17";
   name = "scanmem-${version}";
- 
+
   src = fetchFromGitHub {
     owner  = "scanmem";
     repo   = "scanmem";
     rev    = "v${version}";
-    sha256 = "131rx6cpnlz2x36r0ry80gqapmxpz2qc3h0040xhvp7ydmd4fyjd";
+    sha256 = "17p8sh0rj8yqz36ria5bp48c8523zzw3y9g8sbm2jwq7sc27i7s9";
   };
 
   nativeBuildInputs = [ autoconf automake intltool libtool ];
   buildInputs = [ readline ];
-  
+
   preConfigure = ''
     ./autogen.sh
   '';
   meta = with stdenv.lib; {
     homepage = https://github.com/scanmem/scanmem;
     description = "Memory scanner for finding and poking addresses in executing processes";
-    maintainers = [ maintainers.chattered  ];
+    maintainers = [ maintainers.chattered ];
     platforms = platforms.linux;
     license = licenses.gpl3;
   };
