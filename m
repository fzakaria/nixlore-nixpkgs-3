From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tangled-spindle: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:48 +0000
Message-ID: <605737.patch.580e10e09d9d@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/580e10e09d9d331056df5052af081200738d1bb2
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220848.ze-RMAUpVicMByu5y-P3rPMYUMP5_8KIKnQ5RPX9NlA@z>

Assisted-by: Claude Code (Claude Opus 5.5)
Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 .../ta/tangled-spindle/hydrant-ffi.nix        | 64 +++++++++++++++
 pkgs/by-name/ta/tangled-spindle/package.nix   | 77 +++++++++++++++++++
 2 files changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-spindle/hydrant-ffi.nix
 create mode 100644 pkgs/by-name/ta/tangled-spindle/package.nix

diff --git a/pkgs/by-name/ta/tangled-spindle/hydrant-ffi.nix b/pkgs/by-name/ta/tangled-spindle/hydrant-ffi.nix
new file mode 100644
index 000000000000..15fcc9acd9f1
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-spindle/hydrant-ffi.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromTangled,
+  cmake,
+  pkg-config,
+  aws-lc,
+  zstd,
+  rust-jemalloc-sys,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hydrant-ffi";
+  version = "0-unstable-2026-10-21";
+  __structuredAttrs = true;
+
+  # Must match the version of tangled.org/ptr.pet/hydrant pinned in tangled-spindle's go.mod,
+  # since the Go bindings and this library share a C API
+  src = fetchFromTangled {
+    did = "did:plc:6v3ul2ptnqctyxwkz5ti4amn";
+    rev = "0128352f6b73d26e7ffaa5a79446ef556e452617";
+    hash = "sha256-fm0cuIyHjJTSvleJyLbT4E5KugtanuysL/oMOnGhN3I=";
+  };
+
+  # Upstream's development config links with clang and wild, neither of which is needed
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  cargoHash = "sha256-2x8ALFLTx6QRYyJNPfRjf45N2ww4zpkwfe6jXBRfvHk=";
+
+  cargoBuildFlags = [
+    "--package"
+    "hydrant-ffi"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [ rust-jemalloc-sys ];
+
+  # The static library leaves these to the final link
+  propagatedBuildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  postInstall = ''
+    install -Dm644 ffi/include/hydrant.h -t $out/include
+  '';
+
+  meta = {
+    description = "C bindings for hydrant, an AT Protocol indexer";
+    homepage = "https://tangled.org/ptr.pet/hydrant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esteve ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ta/tangled-spindle/package.nix b/pkgs/by-name/ta/tangled-spindle/package.nix
new file mode 100644
index 000000000000..9bde49c8ab83
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-spindle/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromTangled,
+  callPackage,
+  sqlite,
+  gitMinimal,
+  nix-update-script,
+}:
+
+let
+  hydrant-ffi = callPackage ./hydrant-ffi.nix { };
+in
+buildGoModule (finalAttrs: {
+  pname = "tangled-spindle";
+  version = "1.20.2";
+  __structuredAttrs = true;
+
+  src = fetchFromTangled {
+    did = "did:plc:j5hmlfdrwkvtxm7cjmu7j2is";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k5qfFx6arXOLVx1lVnzSVZtUfaUL87HK6mlVwbRJ2/Y=";
+  };
+
+  vendorHash = "sha256-+z6TXz7OOK6RLVfHj/abEZeb+vd6fkhMlfAfZPbNTSU=";
+
+  subPackages = [ "cmd/spindle" ];
+
+  # Link against the system sqlite instead of the one bundled with go-sqlite3
+  tags = [ "libsqlite3" ];
+
+  buildInputs = [
+    hydrant-ffi
+    sqlite
+  ];
+
+  # hydrant-ffi is a static library whose own dependencies are left to the final link.
+  # Its sha2-asm objects lack a .note.GNU-stack section, which would otherwise give ELF
+  # binaries an executable stack and make thread creation fail under MemoryDenyWriteExecute
+  env.CGO_LDFLAGS = toString (
+    [
+      "-lcrypto-awslc"
+      "-lzstd"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isElf [
+      "-Wl,-z,noexecstack"
+    ]
+  );
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  passthru = {
+    inherit hydrant-ffi;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "CI runner for Tangled, the code hosting platform based on ATProto";
+    homepage = "https://tangled.org/tangled.org/core";
+    changelog = "https://tangled.org/tangled.org/core/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esteve ];
+    mainProgram = "spindle";
+    platforms = lib.platforms.unix;
+  };
+})
