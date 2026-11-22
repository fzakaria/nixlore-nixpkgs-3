From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] con-ron: init at 0-unstable-2026-11-30
Date: Sun, 22 Nov 2026 17:56:22 +0000
Message-ID: <591796.patch.29bde4562e74@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/29bde4562e74cee1767ad88464d1561d35f43972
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
index 000000000000..318d5a51842e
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
+  version = "0-unstable-2026-11-30";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-ron";
+    rev = "45af676e734c2abdf6d3178f86bdf945b701b963";
+    hash = "sha256-UwHHeOwZ6U66u/RdpUjZ6KlnWOPukrO4IHZ0wayN1VM=";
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
