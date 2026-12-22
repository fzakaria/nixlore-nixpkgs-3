From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coost: 3.0.2 -> 4.0.1
Date: Tue, 22 Dec 2026 18:59:03 +0000
Message-ID: <606064.patch.dda1155f7433@nixpkgs.nixlore.dev>
In-Reply-To: <606064@nixpkgs.nixlore.dev>
References: <606064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606064/commits/dda1155f7433861b2e59f92c68baf7a747ba1638
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  4 ++++
 pkgs/by-name/co/coost/package.nix    | 19 +++++++------------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e3c10aaa8fb9..0a3624df2d40 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,10 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `coost` has been updated from 3.0.2 to 4.0.1, which now requires C++17,renames most of the API, and removes HTTP/SSL support, coroutine channels and system API hooks.
+  Only a static library is now provided.
+  See the [upstream release notes](https://github.com/idealvin/coost/releases/tag/v4.0.0) for the migration guide.
+
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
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
