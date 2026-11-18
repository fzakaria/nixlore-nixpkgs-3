From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] copperhound: init at 0.3.0
Date: Wed, 18 Nov 2026 00:55:53 +0000
Message-ID: <589707.patch.d3faf4009792@nixpkgs.nixlore.dev>
In-Reply-To: <589707@nixpkgs.nixlore.dev>
References: <589707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589707/commits/d3faf400979288a293d99eb44fff6a2b90487267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118005553.Gdak0vTvsu_0aHInKrcOkKmyhSDGj31heOJnLQtDY2c@z>

Attack-path analysis for AD, ADCS and Entra ID

https://github.com/BenTheCyberOne/Copperhound
---
 pkgs/by-name/co/copperhound/package.nix | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/co/copperhound/package.nix

diff --git a/pkgs/by-name/co/copperhound/package.nix b/pkgs/by-name/co/copperhound/package.nix
new file mode 100644
index 000000000000..a8a150df33e4
--- /dev/null
+++ b/pkgs/by-name/co/copperhound/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+let
+  version = "0.3.0";
+  src = fetchFromGitHub {
+    owner = "BenTheCyberOne";
+    repo = "Copperhound";
+    tag = "v${version}";
+    hash = "sha256-QiJvyNokE7JgG30webLFVOA0zb/knLZ3BVPlvJudGtU=";
+  };
+
+  web = buildNpmPackage {
+    pname = "copperhound-web";
+    inherit version src;
+
+    sourceRoot = "${src.name}/web";
+
+    npmDepsHash = "sha256-izcREqnAns84pcP6OkVdySC6IpPwX9ynKGo8mPZckg4=";
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+  };
+in
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "copperhound";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-H81dejwFVsS4KFSt6bewLtEoILOY5EnvKD3R0D40Lcs=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/copperhound \
+      --set COPPERHOUND_WEB_DIR ${web}
+  '';
+
+  passthru = {
+    inherit web;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Attack-path analysis for AD, ADCS and Entra ID";
+    homepage = "https://github.com/BenTheCyberOne/Copperhound";
+    changelog = "https://github.com/BenTheCyberOne/Copperhound/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "copperhound";
+  };
+})
