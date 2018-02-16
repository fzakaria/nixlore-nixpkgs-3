From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixing tab and maintainers
Date: Fri, 16 Feb 2018 15:41:08 +0000
Message-ID: <35045.patch.5088917402d7@nixpkgs.nixlore.dev>
In-Reply-To: <35045@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045/commits/5088917402d719156c5bf9ad3770d7222f533da7
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/idsk/default.nix | 42 ++++++++++++-------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/tools/filesystems/idsk/default.nix b/pkgs/tools/filesystems/idsk/default.nix
index 042367693266..617457f55b61 100644
--- a/pkgs/tools/filesystems/idsk/default.nix
+++ b/pkgs/tools/filesystems/idsk/default.nix
@@ -2,29 +2,29 @@
 
 stdenv.mkDerivation rec {
 
-	repo = "idsk";
-	version = "unstable-2018-02-11";
-	rev = "1846729ac3432aa8c2c0525be45cfff8a513e007";
-	name = "${repo}-${version}";
+  repo = "idsk";
+  version = "unstable-2018-02-11";
+  rev = "1846729ac3432aa8c2c0525be45cfff8a513e007";
+  name = "${repo}-${version}";
 
-	meta = with stdenv.lib; {
-		description = "Manipulating CPC dsk images and files";
-		homepage = https://github.com/cpcsdk/idsk ;
-		license = "unknown";
-		maintainers = [ maintainers.bignaux ];
-		platforms = platforms.linux;
-	};
+  meta = with stdenv.lib; {
+    description = "Manipulating CPC dsk images and files";
+    homepage = https://github.com/cpcsdk/idsk ;
+    license = "unknown";
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+  };
 
-	src = fetchFromGitHub {
-		inherit rev repo;
-		owner = "cpcsdk";
-		sha256 = "0d891lvf2nc8bys8kyf69k54rf3jlwqrcczbff8xi0w4wsiy5ckv";
-	};
+  src = fetchFromGitHub {
+    inherit rev repo;
+    owner = "cpcsdk";
+    sha256 = "0d891lvf2nc8bys8kyf69k54rf3jlwqrcczbff8xi0w4wsiy5ckv";
+  };
 
-	nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ];
 
-	installPhase = ''
-		mkdir -p $out/bin
-		cp iDSK $out/bin
-		'';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp iDSK $out/bin
+  '';
 }
