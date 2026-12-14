From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scp-firmware-source: init at 0-unstable-2025-05-13
Date: Mon, 14 Dec 2026 00:27:36 +0000
Message-ID: <602133.patch.473b7f3baf19@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/473b7f3baf193229ce7f24f3f09245c7f032ef7a
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 .../sc/scp-firmware-source/package.nix        | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sc/scp-firmware-source/package.nix

diff --git a/pkgs/by-name/sc/scp-firmware-source/package.nix b/pkgs/by-name/sc/scp-firmware-source/package.nix
new file mode 100644
index 000000000000..2b046b7ebf0a
--- /dev/null
+++ b/pkgs/by-name/sc/scp-firmware-source/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitLab,
+  lib,
+  stdenv,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "scp-firmware-source";
+  version = "0-unstable-2025-05-13";
+
+  src = fetchFromGitLab {
+    domain = "git.gitlab.arm.com";
+    owner = "firmware";
+    repo = "SCP-firmware";
+    rev = "0d48080449e3bd3e5218a31c5f24a6068004c5af";
+    hash = "sha256-+ZZ7gQuaBJ5Iq10DAThWmDgQI8F43Lu4RnkQM5h054A=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r . $out/source
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://git.gitlab.arm.com/firmware/SCP-firmware.git";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Arm SCP/MCP firmware reference implementation";
+    homepage = "https://gitlab.arm.com/firmware/SCP-firmware";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.dmfrpro ];
+  };
+}
