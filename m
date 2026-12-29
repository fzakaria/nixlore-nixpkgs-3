From: "llamato" <tguessbacher@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] serial-tether: Init at 2.9.4
Date: Tue, 29 Dec 2026 19:09:19 +0000
Message-ID: <609068.patch.fa24a010ca39@nixpkgs.nixlore.dev>
In-Reply-To: <609068@nixpkgs.nixlore.dev>
References: <609068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609068/commits/fa24a010ca39997d26d08845229a28a33243e59f
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serial-tether/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/se/serial-tether/package.nix

diff --git a/pkgs/by-name/se/serial-tether/package.nix b/pkgs/by-name/se/serial-tether/package.nix
new file mode 100644
index 000000000000..3bec35771a4a
--- /dev/null
+++ b/pkgs/by-name/se/serial-tether/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+let
+  pname = "serial-tether";
+  version = "0.11.0";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hulryung";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-rSZxVZmZ7riuMgRd9Iwpei3cwQfe17bXoeGTzX4mjH8";
+  };
+  cargoHash = "sha256-g2rjbPrGLFFbn+K0SvTquwAXvTarOW2RVqyE7yLzk9E=";
+  doCheck = false;
+  meta = {
+    description = "Daemon and CLI for sharing a single serial device between multiple clients";
+    homepage = "https://hulryung.github.io/serial-tether/";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "tether";
+    maintainers = with lib.maintainers; [ llamato ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
