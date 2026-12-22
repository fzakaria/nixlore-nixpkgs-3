From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coost: 3.0.2 -> 4.0.1
Date: Tue, 22 Dec 2026 18:59:03 +0000
Message-ID: <606064.patch.394e5d3036f1@nixpkgs.nixlore.dev>
In-Reply-To: <606064@nixpkgs.nixlore.dev>
References: <606064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606064/commits/394e5d3036f12d553e3e02de72907e01e654fc26
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coost/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
index 3c7402c3a708..90cfd0f9ec90 100644
--- a/pkgs/by-name/co/coost/package.nix
+++ b/pkgs/by-name/co/coost/package.nix
@@ -12,34 +12,29 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coost";
-  version = "3.0.2";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "idealvin";
     repo = "coost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HbMenAL/UWsqQ1o7cMeWfwXkLh4GxIKV7iuZQD3hDA8=";
+    hash = "sha256-1L0K7ut/tZtGY0yKIoeaWnSe556XacjTvECaUfxS/i0=";
   };
 
-  postPatch = ''
-    substituteInPlace cmake/coost.pc.in \
-      --replace-fail '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace-fail '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
-  '';
-
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optional withCurl curl ++ lib.optional withOpenSSL openssl;
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-  ]
-  ++ lib.optional withCurl "-DWITH_LIBCURL=ON"
-  ++ lib.optional withOpenSSL "-DWITH_OPENSSL=ON";
+    # static is recommanded by upstream
+    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+    (lib.cmakeBool "FPIC" true)
+  ];
 
   outputs = [
     "out"
     "dev"
   ];
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
     allowedVersions = "^[0-9]";
