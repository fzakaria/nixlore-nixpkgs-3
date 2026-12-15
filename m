From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: quill-log_10
Date: Tue, 15 Dec 2026 15:57:36 +0000
Message-ID: <602827.patch.f5cc77bbc8fe@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827/commits/f5cc77bbc8fe31012e551aeb19a6a6fb8fa01fbb
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-log_10/package.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/qu/quill-log_10/package.nix

diff --git a/pkgs/by-name/qu/quill-log_10/package.nix b/pkgs/by-name/qu/quill-log_10/package.nix
new file mode 100644
index 000000000000..b0ba70beff5a
--- /dev/null
+++ b/pkgs/by-name/qu/quill-log_10/package.nix
@@ -0,0 +1,30 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "quill-log";
+  version = "10.1.0";
+
+  src = fetchFromGitHub {
+    owner = "odygrd";
+    repo = "quill";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nCU+7y2ssvV8VDxQ51fjG4d/vsmWRkHpWWoUaXNTQcQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/odygrd/quill";
+    changelog = "https://github.com/odygrd/quill/blob/master/CHANGELOG.md";
+    downloadPage = "https://github.com/odygrd/quill";
+    description = "Asynchronous Low Latency C++17 Logging Library";
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.andrewfield ];
+  };
+})
