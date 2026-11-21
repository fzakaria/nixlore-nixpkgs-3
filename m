From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxbar: init at 1.0
Date: Sat, 21 Nov 2026 06:41:08 +0000
Message-ID: <591188.patch.a7b438576e76@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188/commits/a7b438576e76873100e47339283d1126a706c3ca
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode GPT-5.6 Luna Fast
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/sxbar.nix             | 16 +++++++++
 pkgs/by-name/sx/sxbar/package.nix | 55 +++++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+)
 create mode 100644 nixos/tests/sxbar.nix
 create mode 100644 pkgs/by-name/sx/sxbar/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fcf37b6fc2f5..8dc1c6611c15 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1795,6 +1795,7 @@ in
     _module.args.part = "user";
   };
   sx = runTest ./sx.nix;
+  sxbar = runTest ./sxbar.nix;
   sympa = runTest ./sympa.nix;
   syncthing = runTest ./syncthing/main.nix;
   syncthing-defaults = runTest ./syncthing/defaults.nix;
diff --git a/nixos/tests/sxbar.nix b/nixos/tests/sxbar.nix
new file mode 100644
index 000000000000..19c47e347109
--- /dev/null
+++ b/nixos/tests/sxbar.nix
@@ -0,0 +1,16 @@
+{ pkgs, ... }:
+{
+  name = "sxbar";
+
+  nodes.machine = {
+    imports = [ ./common/x11.nix ];
+    environment.systemPackages = [ pkgs.sxbar ];
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_x()
+    machine.execute("sxbar >&2 &")
+    machine.wait_for_window("^sxbar$")
+  '';
+}
diff --git a/pkgs/by-name/sx/sxbar/package.nix b/pkgs/by-name/sx/sxbar/package.nix
new file mode 100644
index 000000000000..d01b6f52e724
--- /dev/null
+++ b/pkgs/by-name/sx/sxbar/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libx11,
+  libxinerama,
+  libxft,
+  freetype,
+  fontconfig,
+  pkg-config,
+  nixosTests,
+}:
+
+stdenv.mkDerivation {
+  pname = "sxbar";
+  version = "1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "uint23";
+    repo = "sxbar";
+    tag = "v1.0";
+    hash = "sha256-wAOTUUpMAnnvFOQKgs7BCAg+CurrpY1bQL8hW3DMPps=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/parser.c \
+      --replace-fail '"/usr/local/share/sxbarc"' "\"$out/share/sxbarc\""
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libx11
+    libxinerama
+    libxft
+    freetype
+    fontconfig
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.tests.sxbar = nixosTests.sxbar;
+
+  meta = {
+    description = "The simple, yet powerful, status bar for Xorg";
+    homepage = "https://github.com/uint23/sxbar";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ r1w1s1 ];
+    mainProgram = "sxbar";
+    platforms = lib.platforms.linux;
+  };
+}
