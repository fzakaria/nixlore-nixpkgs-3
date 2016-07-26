From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenmus: 5.4.1 -> 5.4.2
Date: Tue, 26 Jul 2016 17:19:23 +0000
Message-ID: <17279.patch.3df042208306@nixpkgs.nixlore.dev>
In-Reply-To: <17279@nixpkgs.nixlore.dev>
References: <17279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17279/commits/3df04220830638891e16663f20052641c612ee34
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lenmus/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/lenmus/default.nix b/pkgs/applications/misc/lenmus/default.nix
index 976563d11856..b537c378a71f 100644
--- a/pkgs/applications/misc/lenmus/default.nix
+++ b/pkgs/applications/misc/lenmus/default.nix
@@ -7,20 +7,15 @@
 
 stdenv.mkDerivation rec {
   name = "lenmus-${version}";
-  version = "5.4.1";
+  version = "5.4.2";
 
   src = fetchFromGitHub {
     owner = "lenmus";
     repo = "lenmus";
     rev = "Release_${version}";
-    sha256 = "03xar8x38x20cns2gnv34jp0hw0k16sa62kkfhka9iiiw90wfyrp";
+    sha256 = "1n639xr1qxx6rhqs0c6sjxp3bv8cwkmw1vfk1cji7514gj2a9v3p";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "DESTINATION \"/usr/share" "DESTINATION \"$out/share"
-  '';
-
   cmakeFlags = [
     "-DCMAKE_INSALL_PREFIX=$out"
   ];
