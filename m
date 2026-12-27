From: "NACAMURA Mitsuhiro" <m15@m15a.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livox-sdk2: init at 1.5.2
Date: Sun, 27 Dec 2026 07:40:20 +0000
Message-ID: <607945.patch.cd69b3d676e1@nixpkgs.nixlore.dev>
In-Reply-To: <607945@nixpkgs.nixlore.dev>
References: <607945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607945/commits/cd69b3d676e18717edf606390fb56e87cf52c46c
X-GitHub-Login: m15a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livox-sdk2/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/livox-sdk2/package.nix

diff --git a/pkgs/by-name/li/livox-sdk2/package.nix b/pkgs/by-name/li/livox-sdk2/package.nix
new file mode 100644
index 000000000000..a0c028357b21
--- /dev/null
+++ b/pkgs/by-name/li/livox-sdk2/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "livox-sdk2";
+
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "Livox-SDK";
+    repo = "Livox-SDK2";
+    # Missing version tag. See the commit:
+    # https://github.com/Livox-SDK/Livox-SDK2/commit/c0796f04c143143899c87a773d9f6b7136453c0b
+    rev = "c0796f04c143143899c87a773d9f6b7136453c0b";
+    hash = "sha256-eahbd5Nc2hwRx/hkHelVwyiZnUn3W/iQ3K2DyHtaHX8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    # Configuration fails with cmake 4.x as cmake_minimum_required is 3.0 in the source.
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  meta = {
+    description = "Software development kit designed for all Livox lidars such as HAP and Mid-360";
+    homepage = "https://github.com/Livox-SDK/Livox-SDK2";
+    changelog = "https://github.com/Livox-SDK/Livox-SDK2/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ m15a ];
+    platforms = lib.platforms.linux;
+  };
+})
