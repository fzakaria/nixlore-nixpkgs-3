From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tangled-bobbin: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:46 +0000
Message-ID: <605737.patch.29e35108e2c7@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/29e35108e2c7efc30ad0fd69fda4fc942025cebe
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220846.XzPzIf2znTQ6TNwmMEodnC4H3apKc_JnlLrfhvLOqr8@z>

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
