From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lipx: init at 0-unstable-2026-06-04
Date: Sat, 19 Dec 2026 23:40:59 +0000
Message-ID: <604852.patch.ea51ad5afd16@nixpkgs.nixlore.dev>
In-Reply-To: <604852@nixpkgs.nixlore.dev>
References: <604852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604852/commits/ea51ad5afd16665eed6f0d215b7b99e72bfc1aa0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lipx/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/li/lipx/package.nix

diff --git a/pkgs/by-name/li/lipx/package.nix b/pkgs/by-name/li/lipx/package.nix
new file mode 100644
index 000000000000..e2f0e5b97efe
--- /dev/null
+++ b/pkgs/by-name/li/lipx/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "lipx";
+  version = "0-unstable-2026-06-04";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kylon";
+    repo = "Lipx";
+    rev = "4a7c43517960ce76ad954a7144affe1793e87bee";
+    hash = "sha256-hSz4DsgANqSAPV7HiIQ9axlDhj0mOT2yCfcoqewfMbU=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "IPSPatch.h IPSPatch.c" "IPSPatch.c"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 lipx -t $out/bin
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    printf 'hello world' > original.bin
+    printf 'hello there, nixpkgs' > modified.bin
+    $out/bin/lipx create original.bin modified.bin test.ips
+    $out/bin/lipx apply test.ips original.bin
+    cmp original_patched.bin modified.bin
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Command-line tool for creating and applying IPS patches";
+    homepage = "https://github.com/kylon/Lipx";
+    changelog = "https://github.com/kylon/Lipx/blob/master/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.unix;
+    mainProgram = "lipx";
+  };
+}
