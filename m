From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] con-ron: init at 0-unstable-2026-12-15
Date: Sun, 22 Nov 2026 17:56:09 +0000
Message-ID: <591796.patch.6557d1972a1a@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/6557d1972a1a5c08d9366777d350effe36b888a8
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
index 000000000000..8266fffef876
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
+  version = "0-unstable-2026-12-15";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-ron";
+    rev = "f902c7760ff8f4a63d711d8427ba6b10401630da";
+    hash = "sha256-QOdV6yPOBnWlqdCZON4q8vnpUoyQP6k/9IOU42aLHFg=";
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
