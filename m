From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nuked-sc55-clap: init at 0.12.0
Date: Tue, 29 Dec 2026 03:49:20 +0000
Message-ID: <608795.patch.bbaec14fb9f1@nixpkgs.nixlore.dev>
In-Reply-To: <608795@nixpkgs.nixlore.dev>
References: <608795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608795/commits/bbaec14fb9f18ad5ac9aa638e75f6c46a12f259c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuked-sc55-clap/package.nix | 71 +++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/nu/nuked-sc55-clap/package.nix

diff --git a/pkgs/by-name/nu/nuked-sc55-clap/package.nix b/pkgs/by-name/nu/nuked-sc55-clap/package.nix
new file mode 100644
index 000000000000..d978c2b60074
--- /dev/null
+++ b/pkgs/by-name/nu/nuked-sc55-clap/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fetchpatch2,
+  nix-update-script,
+  pkg-config,
+  speexdsp,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nuked-sc55-clap";
+  version = "0.12.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "johnnovak";
+    repo = "Nuked-SC55-CLAP";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SWGREqAfnq/7KEAbAtE2m8p1QlyqW84szlgkUFmdex4=";
+  };
+
+  # fix missing size_t on Darwin
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/jcmoyer/Nuked-SC55/commit/326cdb4025a85e8d84fd3aa1f5803d562523b2ec.patch?full_index=1";
+      hash = "sha256-B1GxMTtHTh7FkOorWZABgUWXdAgyrg2wQiLxuwcuG24=";
+      extraPrefix = "src/nuked-sc55/";
+      name = "include-cstddef.patch";
+      stripLen = 2;
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ writableTmpDirAsHomeHook ];
+
+  buildInputs = [
+    speexdsp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/clap
+    cp -r Nuked-SC55.clap $out/lib/clap/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLAP plugin of the Nuked SC-55 Roland SC-55 emulator";
+    longDescription = ''
+      Emulates the Roland SC-55 family of Sound Canvas synthesizers. The
+      original ROM files are required and are not included.
+    '';
+    homepage = "https://github.com/johnnovak/Nuked-SC55-CLAP";
+    changelog = "https://github.com/johnnovak/Nuked-SC55-CLAP/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
