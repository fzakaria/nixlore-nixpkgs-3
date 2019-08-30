From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-cloud-cpp: fix pkgs.enableDebugging
Date: Fri, 30 Aug 2019 13:58:41 +0000
Message-ID: <67769.patch.9576c843fd6d@nixpkgs.nixlore.dev>
In-Reply-To: <67769@nixpkgs.nixlore.dev>
References: <67769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67769/commits/9576c843fd6d29db73973431289d2d2f1d8bac6f
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/google-cloud-cpp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
index 313f95253297..26e6c3f627f1 100644
--- a/pkgs/development/libraries/google-cloud-cpp/default.nix
+++ b/pkgs/development/libraries/google-cloud-cpp/default.nix
@@ -55,6 +55,9 @@ in stdenv.mkDerivation rec {
     sed -e 's,''${CMAKE_INSTALL_LIBDIR},lib64,g' \
         -e 's,;lib64,lib,g' \
         -i cmake/ExternalProjectHelper.cmake
+
+    # Remove check_cxx_compiler_flag calls. they cause compilation failure when this package is used with pkgs.enableDebugging
+    sed -e 's,check_cxx_compiler_flag(-W,#check_cxx_compiler_flag(-W,g' -i cmake/GoogleCloudCppCommon.cmake
   '';
 
   preFixup = ''
