From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsync-rs: init at 0.3.0
Date: Fri, 27 Nov 2026 15:31:14 +0000
Message-ID: <594228.patch.48024e491bd9@nixpkgs.nixlore.dev>
In-Reply-To: <594228@nixpkgs.nixlore.dev>
References: <594228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594228/commits/48024e491bd9a50401aca6113587fa7a4a15878f
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsync-rs/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsync-rs/package.nix

diff --git a/pkgs/by-name/zs/zsync-rs/package.nix b/pkgs/by-name/zs/zsync-rs/package.nix
new file mode 100644
index 000000000000..067a07101804
--- /dev/null
+++ b/pkgs/by-name/zs/zsync-rs/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zsync-rs";
+  version = "0.3.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-LAU51dbMNl79reHkC6EyHfyZANyFVqgmceOzs54iB10=";
+  };
+
+  cargoHash = "sha256-HUba2g4UTzsDc62DoDVyrYWSN3kGyeo28nHFPR5C0Ic=";
+
+  postInstall = ''
+    mv $out/bin/zsync $out/bin/zsync-rs
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # The HTTP tests bind a local port, which the Darwin sandbox blocks.
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Rsync algorithm over HTTP with JSON progress";
+    homepage = "https://github.com/QaidVoid/zsync-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MuntasirSZN ];
+    platforms = lib.platforms.unix;
+    mainProgram = "zsync-rs";
+  };
+})
