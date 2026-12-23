From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] aws-sdk-cpp: use --replace-fail
Date: Wed, 23 Dec 2026 11:45:57 +0000
Message-ID: <606376.patch.c7144e65b554@nixpkgs.nixlore.dev>
In-Reply-To: <606376@nixpkgs.nixlore.dev>
References: <606376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606376/commits/c7144e65b55410d8bc831c48c807bb61d052df28
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sdk-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sdk-cpp/package.nix b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
index eb02000fe20e..0aa08cc59f9f 100644
--- a/pkgs/by-name/aw/aws-sdk-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
@@ -50,14 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
     # having to pass `AWS_CORE_HEADER_FILE` explicitly to cmake configure
     # when using find_package(AWSSDK CONFIG)
     substituteInPlace cmake/AWSSDKConfig.cmake \
-      --replace 'C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core' \
+      --replace-fail 'C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core' \
         'C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core"
             "${placeholder "dev"}/include/aws/core'
 
     # Avoid blanket -Werror to evade build failures on less
     # tested compilers.
     substituteInPlace cmake/compiler_settings.cmake \
-      --replace '"-Werror"' ' '
+      --replace-fail '"-Werror"' ' '
 
     # Flaky on Hydra
     rm tests/aws-cpp-sdk-core-tests/aws/auth/AWSCredentialsProviderTest.cpp
