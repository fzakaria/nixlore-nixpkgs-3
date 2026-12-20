From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elf-tools: init at 0-unstable-2026-07-20
Date: Sun, 20 Dec 2026 09:06:11 +0000
Message-ID: <604994.patch.64bbb5cb455e@nixpkgs.nixlore.dev>
In-Reply-To: <604994@nixpkgs.nixlore.dev>
References: <604994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604994/commits/64bbb5cb455e37e5a4a4540ed4367fa4706720e6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/el/elf-tools/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/el/elf-tools/package.nix

diff --git a/pkgs/by-name/el/elf-tools/package.nix b/pkgs/by-name/el/elf-tools/package.nix
new file mode 100644
index 000000000000..84d81306bf72
--- /dev/null
+++ b/pkgs/by-name/el/elf-tools/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  flex,
+  meson,
+  ninja,
+  pkg-config,
+  libpng,
+  versionCheckHook,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "elf-tools";
+  version = "0-unstable-2026-07-20";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nunuhara";
+    repo = "elf-tools";
+    rev = "13a547da3ef7415368e99fb55a018e7e9f650d20";
+    fetchSubmodules = true;
+    hash = "sha256-LpzvyGroYMazn+tUBUhnG5CHDJox+ZqOEtaVSnMRPvY=";
+  };
+
+  postPatch = ''
+    substituteInPlace version.h.in \
+      --replace-fail "@VCS_TAG@" "${finalAttrs.version}"
+  '';
+
+  nativeBuildInputs = [
+    bison
+    flex
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [ libpng ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Tools for viewing and editing file formats used in elf and Silky's games";
+    homepage = "https://github.com/nunuhara/elf-tools";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "elf";
+    platforms = lib.platforms.unix;
+  };
+})
