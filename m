From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] verusfmt: init at 0.7.4
Date: Mon, 30 Nov 2026 18:24:46 +0000
Message-ID: <595697.patch.6c4cbd4878a9@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/6c4cbd4878a99330a344dfa3a810b6b783cd15e6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ve/verusfmt/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ve/verusfmt/package.nix

diff --git a/pkgs/by-name/ve/verusfmt/package.nix b/pkgs/by-name/ve/verusfmt/package.nix
new file mode 100644
index 000000000000..eae579a14093
--- /dev/null
+++ b/pkgs/by-name/ve/verusfmt/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  rustfmt,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "verusfmt";
+  version = "0.7.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "verus-lang";
+    repo = "verusfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zaw90tm6R8hhcwLGyotNmoW86ZHQPmn/iqJvHqxXCbM=";
+  };
+
+  cargoHash = "sha256-uZwL5DTdcvpNkuTDh3YJY9/SPWm5yDRi/5qBldhd6ro=";
+
+  # drop axoupdater self-updater
+  buildNoDefaultFeatures = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  nativeCheckInputs = [ rustfmt ];
+
+  postInstall = ''
+    wrapProgram $out/bin/verusfmt --suffix PATH : ${lib.makeBinPath [ rustfmt ]}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Opinionated formatter for Verus";
+    homepage = "https://github.com/verus-lang/verusfmt";
+    changelog = "https://github.com/verus-lang/verusfmt/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    mainProgram = "verusfmt";
+  };
+})
