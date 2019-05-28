From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Address comments by @aanderse
Date: Tue, 28 May 2019 16:49:44 +0000
Message-ID: <62161.patch.6f07f1598f15@nixpkgs.nixlore.dev>
In-Reply-To: <62161@nixpkgs.nixlore.dev>
References: <62161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62161/commits/6f07f1598f15169a96dcc0e91ecdb1cb79c13282
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qview/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/qview/default.nix b/pkgs/applications/graphics/qview/default.nix
index 7e8ec9a38983..0595ab2963ca 100644
--- a/pkgs/applications/graphics/qview/default.nix
+++ b/pkgs/applications/graphics/qview/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchFromGitHub, qmake}:
 stdenv.mkDerivation rec {
-  name = "qview-${version}";
+  pname = "qview";
   version = "2.0";
   src = fetchFromGitHub {
     owner = "jurplel";
     repo = "qView";
-    rev = "${version}";
+    rev = version;
     sha256 = "1s29hz44rb5dwzq8d4i4bfg77dr0v3ywpvidpa6xzg7hnnv3mhi5";
   };
   nativeBuildInputs = [ qmake ];
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   '';
   meta = with stdenv.lib; {
     description = "Practical and minimal image viewer";
-    homepage = https://interversehq.com/qview/;
+    homepage = "https://interversehq.com/qview/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ acowley ];
     platforms = platforms.all;
