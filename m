From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixes according to PR
Date: Fri, 16 Feb 2018 15:41:06 +0000
Message-ID: <35045.patch.d93933e434ee@nixpkgs.nixlore.dev>
In-Reply-To: <35045@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045/commits/d93933e434eedf1159325901b06413e019bd9dfd
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/idsk/default.nix | 27 +++++++++++--------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/filesystems/idsk/default.nix b/pkgs/tools/filesystems/idsk/default.nix
index 20a292391593..409d9dd8485e 100644
--- a/pkgs/tools/filesystems/idsk/default.nix
+++ b/pkgs/tools/filesystems/idsk/default.nix
@@ -1,26 +1,23 @@
-
 { stdenv, fetchFromGitHub, cmake }:
 
 stdenv.mkDerivation rec {
 
-	pname = "idsk";
-  version = "0.16";
-  rev = "1846729ac3432aa8c2c0525be45cfff8a513e007";
-  short_rev = "${builtins.substring 0 7 rev}";
-	name = "${pname}-${version}-${short_rev}";
+	repo = "idsk";
+	version = "unstable-2018-02-11";
+	rev = "1846729ac3432aa8c2c0525be45cfff8a513e007";
+	name = "${repo}-${version}";
 
-  meta = with stdenv.lib; {
-    description = "manipulating cpc dsk images and files";
-    homepage = https://github.com/cpcsdk/idsk ;
-    license = "unknown";
-    maintainers = [ maintainers.genesis ];
-    platforms = platforms.linux;
-  };
+	meta = with stdenv.lib; {
+		description = "Manipulating CPC dsk images and files";
+		homepage = https://github.com/cpcsdk/idsk ;
+		license = "unknown";
+		maintainers = [ maintainers.bignaux ];
+		platforms = platforms.linux;
+	};
 
 	src = fetchFromGitHub {
+		inherit rev repo;
 		owner = "cpcsdk";
-		repo  = "${pname}";
-		rev = "${rev}";
 		sha256 = "0d891lvf2nc8bys8kyf69k54rf3jlwqrcczbff8xi0w4wsiy5ckv";
 	};
 
