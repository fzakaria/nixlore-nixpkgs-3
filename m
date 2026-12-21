From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tangled-bobbin: init at 1.21.0
Date: Mon, 21 Dec 2026 22:08:46 +0000
Message-ID: <605737.patch.680705bdbf40@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/680705bdbf40dc2995749a6f6d1d0c0f0d6d07ef
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Esteve Fernandez <esteve@apache.org>
---
 pkgs/by-name/ta/tangled-bobbin/package.nix | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-bobbin/package.nix

diff --git a/pkgs/by-name/ta/tangled-bobbin/package.nix b/pkgs/by-name/ta/tangled-bobbin/package.nix
new file mode 100644
index 000000000000..a42587523130
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-bobbin/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  tangled-knot,
+  pkg-config,
+  protobuf,
+  aws-lc,
+  zstd,
+  rust-jemalloc-sys-unprefixed,
+  cacert,
+  gitMinimal,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tangled-bobbin";
+  # Upstream does not version or tag bobbin (its crates use the 0.0.1 workspace placeholder),
+  # so build it from the same snapshot of the shared workspace as the knot
+  inherit (tangled-knot) version src cargoDeps;
+  __structuredAttrs = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "bobbin"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+    # bobbin enables tikv-jemallocator's unprefixed_malloc_on_supported_platforms
+    rust-jemalloc-sys-unprefixed
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  # Tests start servers on localhost
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Index of the Tangled network, serving the Tangled API";
+    homepage = "https://tangled.org/tangled.org/core";
+    changelog = "https://tangled.org/tangled.org/core/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esteve ];
+    mainProgram = "bobbin";
+    platforms = lib.platforms.unix;
+  };
+})
