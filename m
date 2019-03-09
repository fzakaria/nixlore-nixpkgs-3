From: "Mitchell Fossen" <msfossen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixes as suggested
Date: Sat, 09 Mar 2019 18:55:33 +0000
Message-ID: <57136.patch.85caef02058b@nixpkgs.nixlore.dev>
In-Reply-To: <57136@nixpkgs.nixlore.dev>
References: <57136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57136/commits/85caef02058b37c0e0ce02bb77588e7a4143e386
X-GitHub-Login: mfossen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/moosefs/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/moosefs/default.nix b/pkgs/tools/filesystems/moosefs/default.nix
index f47dd49c406e..03966533e3a3 100644
--- a/pkgs/tools/filesystems/moosefs/default.nix
+++ b/pkgs/tools/filesystems/moosefs/default.nix
@@ -11,12 +11,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "moosefs-${version}";
+  pname = "moosefs";
   version = "3.0.103";
 
   src = fetchFromGitHub {
-    owner = "moosefs";
-    repo = "moosefs";
+    owner = pname;
+    repo = pname;
     rev = "v${version}";
     sha256 = "0pqralv57ci4zwd75hz4pxmd4l9d4nib2mcsvrb6jndxqkaqcvns";
   };
@@ -24,8 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig makeWrapper ];
 
   buildInputs =
-    [ fuse libpcap zlib   
-    ];
+    [ fuse libpcap zlib ];
 
   postInstall = ''
     wrapProgram $out/sbin/mfscgiserv \
