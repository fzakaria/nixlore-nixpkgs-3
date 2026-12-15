From: "InnocentZero" <1nn0c3n7z3r0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratune: init at 0.17.1
Date: Tue, 15 Dec 2026 16:00:08 +0000
Message-ID: <602830.patch.98f1f5bb67e7@nixpkgs.nixlore.dev>
In-Reply-To: <602830@nixpkgs.nixlore.dev>
References: <602830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602830/commits/98f1f5bb67e725e3cdd401df6e9e1d090815768b
X-GitHub-Login: InnocentZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratune/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratune/package.nix

diff --git a/pkgs/by-name/ra/ratune/package.nix b/pkgs/by-name/ra/ratune/package.nix
new file mode 100644
index 000000000000..112f58874911
--- /dev/null
+++ b/pkgs/by-name/ra/ratune/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  alsa-lib,
+  dbus,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ratune";
+  version = "0.17.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acmagn";
+    repo = "ratune";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vEJyqRPsA3ExbugKpMcOp8+D1TCHfBjzXM+zil6LRDo=";
+  };
+
+  cargoHash = "sha256-4PZWG7wdTDXnrOsPHPrOJnAOc6vWm8JkS7z5enfNlTg=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    dbus
+    openssl
+  ];
+
+  # The player tests use a loopback HTTP server to serve audio fixtures.
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal music player for Subsonic-compatible servers";
+    homepage = "https://github.com/acmagn/ratune";
+    changelog = "https://github.com/acmagn/ratune/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ InnocentZero ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "ratune";
+  };
+})
