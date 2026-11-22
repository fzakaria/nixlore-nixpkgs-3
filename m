From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] con-ron: init at 0-unstable-2026-11-18
Date: Sun, 22 Nov 2026 17:56:20 +0000
Message-ID: <591796.patch.8fde145923e4@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/8fde145923e4ba8dfcac80be18acccc13e8fd928
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/con-ron/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/co/con-ron/package.nix

diff --git a/pkgs/by-name/co/con-ron/package.nix b/pkgs/by-name/co/con-ron/package.nix
new file mode 100644
index 000000000000..64fe018dbefa
--- /dev/null
+++ b/pkgs/by-name/co/con-ron/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "con-ron";
+  version = "0-unstable-2026-11-18";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-ron";
+    rev = "c77150ee9c51256a2e6ff5363b2e026e30126fe6";
+    hash = "sha256-50FcX5lABMekRUjDVUWXBLf8ZqxaacYX7vm7CBnVREY=";
+  };
+
+  cargoHash = "sha256-cxUCIOZDmZ1F2YoNQ2+C5XRUxPowGHZdVJ7ZPhnOjUc=";
+
+  meta = {
+    description = "Rust port of con-leche";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/leanprover/con-ron";
+    maintainers = with lib.maintainers; [
+      alejo7797
+      stephen-huan
+    ];
+  };
+}
