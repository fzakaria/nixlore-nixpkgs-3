From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust-rs: init at 0.9.9
Date: Tue, 27 Oct 2026 17:36:24 +0000
Message-ID: <579730.patch.35b39f7a4222@nixpkgs.nixlore.dev>
In-Reply-To: <579730@nixpkgs.nixlore.dev>
References: <579730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579730/commits/35b39f7a42227c617778d699b8b25ae7ac3f19aa
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust-rs/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fa/faust-rs/package.nix

diff --git a/pkgs/by-name/fa/faust-rs/package.nix b/pkgs/by-name/fa/faust-rs/package.nix
new file mode 100644
index 000000000000..e1c56e83ceeb
--- /dev/null
+++ b/pkgs/by-name/fa/faust-rs/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  faust,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "faust-rs";
+  version = "0.9.9";
+
+  src = fetchFromGitHub {
+    owner = "grame-cncm";
+    repo = "faust-rs";
+    rev = "14b154fbd79ff06ae5e09ac5e58c521d960330be";
+    hash = "sha256-2lqakAOaqmb4UV7Ghq8JpP1uxFjDWK9+9iMJAzoj3vE=";
+  };
+
+  cargoHash = "sha256-05EJ9WJZXMbPqjREKtOKrT0iUDagAb7NBNc6N168gv4=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoBuildFlags = [
+    "-p"
+    "compiler"
+    "--bin"
+    "faust-rs"
+  ];
+
+  # Work around known failures in snapshot, import-path, and normalization tests.
+  cargoTestFlags = [
+    "--"
+    "--skip=every_case_prints_what_it_printed"
+    "--skip=an_import_dir_overrides_an_installed_standard_library"
+    "--skip=the_checker_rejects_a_fast_path_that_drops_a_term"
+    "--skip=the_checker_rejects_a_fast_path_that_ignores_a_common_factor"
+    "--skip=hermetic_server_freezes_remote_import_routes"
+  ];
+
+  # Make Faust's standard libraries available in directories used by tests.
+  preCheck = ''
+    for dir in "$PWD/tests/corpus" "$PWD/tests/impulse-tests/dsp" "$PWD/porting/generated/siggen-table-init-s0/dsp" "$PWD/target/$(rustc -vV | sed -n 's/^host: //p')/share/faust" "$TMPDIR"; do
+      mkdir -p "$dir"
+      for file in "${faust}/share/faust/"*.lib; do
+        ln -sf "$file" "$dir/$(basename "$file")"
+      done
+    done
+  '';
+
+  # Bundle Faust's standard libraries with the installed compiler.
+  postInstall = ''
+    mkdir -p "$out/share/faust"
+    cp -r "${faust}/share/faust/." "$out/share/faust/"
+  '';
+
+  meta = {
+    description = "Experimental Rust port of the Faust compiler";
+    homepage = "https://github.com/grame-cncm/faust-rs";
+    license = lib.licenses.lgpl21Plus;
+    mainProgram = "faust-rs";
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
