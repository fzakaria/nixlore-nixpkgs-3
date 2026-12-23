From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] aws-sdk-cpp: fix passthru.tests.cmake-find-package
Date: Wed, 23 Dec 2026 11:46:00 +0000
Message-ID: <606376.patch.dcf824a0415a@nixpkgs.nixlore.dev>
In-Reply-To: <606376@nixpkgs.nixlore.dev>
References: <606376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606376/commits/dcf824a0415a17b23d95e51bed779cab055afdc8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   No cmake_minimum_required command is present.  A line of code such as
>
>     cmake_minimum_required(VERSION 4.5)
>
>   should be added at the top of the file.  The version specified may be lower
>   if you wish to support older CMake versions for this project.  For more
>   information run "cmake --help-policy CMP0000".
---
 pkgs/by-name/aw/aws-sdk-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aw/aws-sdk-cpp/package.nix b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
index d2cfb96b1643..17e4d874bbcb 100644
--- a/pkgs/by-name/aw/aws-sdk-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
@@ -134,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
         buildInputs = [ aws-sdk-cpp ];
         buildCommand = ''
           cat > CMakeLists.txt <<'EOF'
+          cmake_minimum_required(VERSION 4.5)
           find_package(AWSSDK)
           EOF
 
