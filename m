From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oxfmt-minimal: init at 0.84.0
Date: Tue, 22 Dec 2026 07:05:12 +0000
Message-ID: <605880.patch.dfdd9eac2d4a@nixpkgs.nixlore.dev>
In-Reply-To: <605880@nixpkgs.nixlore.dev>
References: <605880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605880/commits/dfdd9eac2d4a4d7b7330e870b3206c1695e3c2cd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ox/oxfmt-minimal/package.nix | 58 +++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxfmt-minimal/package.nix

diff --git a/pkgs/by-name/ox/oxfmt-minimal/package.nix b/pkgs/by-name/ox/oxfmt-minimal/package.nix
new file mode 100644
index 000000000000..97933de4ae52
--- /dev/null
+++ b/pkgs/by-name/ox/oxfmt-minimal/package.nix
@@ -0,0 +1,58 @@
+{
+  rustPlatform,
+  cmake,
+  oxfmt,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage {
+  __structuredAttrs = true;
+
+  pname = "oxfmt-minimal";
+  inherit (oxfmt) version src cargoDeps;
+
+  # cmake is only for libmimalloc-sys2's build script
+  nativeBuildInputs = [ cmake ];
+  dontUseCmakeConfigure = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "oxfmt"
+    "--bin"
+    "oxfmt"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "oxfmt"
+  ];
+
+  buildNoDefaultFeatures = true; # no Node.js bindings
+  buildFeatures = [ "allocator" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cd "$(mktemp -d)"
+    printf 'const x={a:1}\n' > test.ts
+    "$out/bin/oxfmt" test.ts
+    diff -u <(printf 'const x = { a: 1 };\n') test.ts
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    inherit (oxfmt.meta)
+      description
+      homepage
+      downloadPage
+      changelog
+      license
+      maintainers
+      ;
+    longDescription = "This build omits the Node.js bindings, so it has no language server, stdin input, JS/TS config files, Tailwind class sorting, or MDX and Handlebars formatting.";
+    mainProgram = "oxfmt";
+  };
+}
