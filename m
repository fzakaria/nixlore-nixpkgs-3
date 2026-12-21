From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-secure: init at 0.2.1
Date: Mon, 21 Dec 2026 20:53:26 +0000
Message-ID: <605708.patch.ea79cbdfbe6e@nixpkgs.nixlore.dev>
In-Reply-To: <605708@nixpkgs.nixlore.dev>
References: <605708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605708/commits/ea79cbdfbe6e945ed4a7b99cba477dd33041353b
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Zed, GPT-6 Luna
---
 pkgs/by-name/wa/way-secure/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/wa/way-secure/package.nix

diff --git a/pkgs/by-name/wa/way-secure/package.nix b/pkgs/by-name/wa/way-secure/package.nix
new file mode 100644
index 000000000000..1b0cdf04c46b
--- /dev/null
+++ b/pkgs/by-name/wa/way-secure/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromSourcehut,
+  installShellFiles,
+  lib,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "way-secure";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = "way-secure";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fUK5y4U/g3nGnGSPwHykAok0VfddY4Sp/QItd3u5Ers=";
+  };
+
+  cargoHash = "sha256-QzPJPUQjwAtqJiCqQM8lmtdxQDOLTsZrIIpjkyKNDNI=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage "$src/way-secure.1"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/way-secure" --help
+    runHook postInstallCheck
+  '';
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Helper for creating Wayland security contexts";
+    homepage = "https://git.sr.ht/~whynothugo/way-secure";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ jluttine ];
+    mainProgram = "way-secure";
+    platforms = lib.platforms.linux;
+  };
+})
