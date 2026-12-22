From: "fdeitylink" <11952260+fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-studio-exporter: init at 1.0.0
Date: Tue, 22 Dec 2026 06:51:06 +0000
Message-ID: <605875.patch.22c9e2b5a54d@nixpkgs.nixlore.dev>
In-Reply-To: <605875@nixpkgs.nixlore.dev>
References: <605875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605875/commits/22c9e2b5a54d3caf49947f5d96e68c955ac4dd61
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio-exporter/fix-cgo-ldflags.patch | 26 ++++++++
 .../plugins/obs-studio-exporter/package.nix   | 66 +++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/fix-cgo-ldflags.patch
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/fix-cgo-ldflags.patch b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/fix-cgo-ldflags.patch
new file mode 100644
index 000000000000..06f30f3bbbf2
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/fix-cgo-ldflags.patch
@@ -0,0 +1,26 @@
+diff --git a/callbacks.go b/callbacks.go
+index fac3ab9..426b233 100644
+--- a/callbacks.go
++++ b/callbacks.go
+@@ -17,7 +17,7 @@ package main
+ /*
+ #cgo CFLAGS: -I. -Ithird_party/obs-studio/libobs -Ithird_party/obs-studio/libobs/util
+ #cgo darwin LDFLAGS: -F. -framework libobs
+-#cgo linux LDFLAGS: -L. -L/usr/lib/x86_64-linux-gnu -l:libobs.so.0
++#cgo linux LDFLAGS: -L. -lobs
+ #cgo windows LDFLAGS: -L. -lobs
+ #include <obs-module.h>
+ #include <obs.h>
+diff --git a/main.go b/main.go
+index 4a099d6..0d1eadb 100644
+--- a/main.go
++++ b/main.go
+@@ -18,7 +18,7 @@ package main
+ /*
+ #cgo CFLAGS: -I. -Ithird_party/obs-studio/libobs
+ #cgo darwin LDFLAGS: -F. -framework libobs
+-#cgo linux LDFLAGS: -L. -L/usr/lib/x86_64-linux-gnu -l:libobs.so.0
++#cgo linux LDFLAGS: -L. -lobs
+ #cgo windows LDFLAGS: -L. -lobs
+ #include <obs-module.h>
+ #include <obs.h>
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/package.nix
new file mode 100644
index 000000000000..dbd5062835b1
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-studio-exporter/package.nix
@@ -0,0 +1,66 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  nix-update-script,
+  obs-studio,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "obs-studio-exporter";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lukegb";
+    repo = "obs_studio_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PDNZiYmZBGYnVW+6mKZw8H1lNv8J2WTahdC0y6lJ3fA=";
+  };
+
+  vendorHash = "sha256-r9HW4xZz7L3KtBi9ex/vGyC8rVXP97XGhJBvEqwDEYY=";
+
+  patches = [
+    ./fix-cgo-ldflags.patch
+  ];
+
+  buildInputs = [
+    obs-studio
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  env = {
+    CGO_CFLAGS =
+      "-I${obs-studio}/include/obs"
+      + lib.strings.optionalString stdenv.hostPlatform.isDarwin " -I${obs-studio}/Library/Frameworks/libobs.framework/Headers";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    go build -buildmode=c-shared -o obs-studio-exporter.so .
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/obs-modules/plugins
+    mv obs-studio-exporter.so $out/lib/obs-modules/plugins
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prometheus exporter for metrics from OBS Studio";
+    homepage = "https://github.com/lukegb/obs_studio_exporter";
+    maintainers = with lib.maintainers; [ fdeitylink ];
+    license = lib.licenses.asl20;
+    inherit (obs-studio.meta) platforms;
+  };
+})
