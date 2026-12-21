From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] tangled-bobbin: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:46 +0000
Message-ID: <605737.patch.858de382105d@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/858de382105d6955b106df9afb094ab1f2b7351a
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220846.RA8k8PzsmPDeSSpwMxEgCnGukotNQlKebvT-OGRK2o0@z>

---
 pkgs/by-name/ta/tangled-bobbin/package.nix | 58 ++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-bobbin/package.nix

diff --git a/pkgs/by-name/ta/tangled-bobbin/package.nix b/pkgs/by-name/ta/tangled-bobbin/package.nix
new file mode 100644
index 000000000000..acee3dc9288f
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-bobbin/package.nix
@@ -0,0 +1,58 @@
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
+  # Lives in the same workspace as the knot and is released together with it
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
