From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ublksrv: init at 1.10
Date: Sat, 26 Dec 2026 09:36:39 +0000
Message-ID: <607570.patch.1ac9c6c49ea7@nixpkgs.nixlore.dev>
In-Reply-To: <607570@nixpkgs.nixlore.dev>
References: <607570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607570/commits/1ac9c6c49ea74af761aee6f98b1e81ddbda7e2cb
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ublksrv/package.nix | 104 ++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/ub/ublksrv/package.nix

diff --git a/pkgs/by-name/ub/ublksrv/package.nix b/pkgs/by-name/ub/ublksrv/package.nix
new file mode 100644
index 000000000000..cb6f2faa8275
--- /dev/null
+++ b/pkgs/by-name/ub/ublksrv/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  liburing,
+  testers,
+  autoreconfHook,
+  validatePkgConfig,
+  udevCheckHook,
+  versionCheckHook,
+  coreutils,
+  libnfs,
+  libiscsi,
+  gnutls,
+  bashNonInteractive,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ublksrv";
+  version = "1.10";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ublk-org";
+    repo = "ublksrv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hlGVS+6+X1Jht729wkxfRD5yRFjD9SRdnbMyNmZZNqY=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    liburing
+    libnfs
+    libiscsi
+    gnutls
+    bashNonInteractive
+  ];
+
+  configureFlags = [
+    (lib.withFeature true "libnfs")
+    (lib.withFeature true "libiscsi")
+    (lib.withFeature true "gnutls")
+  ];
+
+  postPatch = ''
+    echo "${finalAttrs.version}" > VERSION
+  '';
+
+  postInstall = ''
+    mkdir -p $out/libexec $out/lib/udev/rules.d
+
+    mv $out/sbin/ublk_{chown{,_docker}.sh,user_id} $out/libexec
+    substituteInPlace $out/libexec/ublk_chown{,_docker}.sh \
+      --replace-fail /usr/bin/chown ${lib.getExe' coreutils "chown"}
+
+    install -m644 -t $out/lib/udev/rules.d utils/ublk_dev.rules
+    substituteInPlace $out/lib/udev/rules.d/ublk_dev.rules \
+      --replace-fail /usr/local/sbin/ublk_chown.sh $out/libexec/ublk_chown.sh
+  '';
+
+  nativeInstallCheckInputs = [
+    validatePkgConfig
+    udevCheckHook
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    description = "Userspace daemon of the ublk framework";
+    homepage = "https://github.com/ublk-org/ublksrv";
+    mainProgram = "ublk";
+    platforms = lib.platforms.linux;
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          mit
+          gpl2Only
+        ])
+        (OR [
+          mit
+          lgpl21Only
+        ])
+        gpl2Only
+      ];
+    pkgConfigModules = [ "ublksrv" ];
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
