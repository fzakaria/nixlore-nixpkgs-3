From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] xi-editor + frontends: init xi-core, gxi, kod, xi-term
Date: Tue, 16 Oct 2018 22:19:38 +0000
Message-ID: <48593.patch.4a0e8aabab44@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/4a0e8aabab44fbb2a7bbacfd95c4bbebce911ac4
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc #32713

Based on initial packaging work by @ayyjayess.
---
 pkgs/applications/editors/xi/default.nix      | 37 ++++++++++++++
 pkgs/applications/editors/xi/gxi/default.nix  | 33 +++++++++++++
 pkgs/applications/editors/xi/kod/default.nix  | 31 ++++++++++++
 pkgs/applications/editors/xi/kod/deps.nix     | 48 +++++++++++++++++++
 pkgs/applications/editors/xi/wrapper.nix      | 13 +++++
 .../editors/xi/xi-term/default.nix            | 28 +++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++-
 7 files changed, 196 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/xi/default.nix
 create mode 100644 pkgs/applications/editors/xi/gxi/default.nix
 create mode 100644 pkgs/applications/editors/xi/kod/default.nix
 create mode 100644 pkgs/applications/editors/xi/kod/deps.nix
 create mode 100644 pkgs/applications/editors/xi/wrapper.nix
 create mode 100644 pkgs/applications/editors/xi/xi-term/default.nix

diff --git a/pkgs/applications/editors/xi/default.nix b/pkgs/applications/editors/xi/default.nix
new file mode 100644
index 000000000000..0aaf4c8bbf7b
--- /dev/null
+++ b/pkgs/applications/editors/xi/default.nix
@@ -0,0 +1,37 @@
+{ lib, fetchFromGitHub, rustPlatform, newScope }:
+
+let
+  version = "2018-10-16";
+  xi-editor-src = fetchFromGitHub {
+    owner = "xi-editor";
+    repo = "xi-editor";
+    rev = "420d6e0653e6749bd5c58d2c32e9c88ff5b487a6";
+    sha256 = "1fjq2gp8iyig6flr46vpiikr3jfv4jqb400v98lkhz23g9z4v0vr";
+  };
+  callPackage = newScope self;
+  self = {
+    xi-core = rustPlatform.buildRustPackage {
+      name = "xi-core-${version}";
+      inherit version;
+
+      src = xi-editor-src;
+
+      sourceRoot = "source/rust";
+
+      cargoSha256 = "078cwlqdafa8mna2kmg9zbs4sd3g8dl07x9xqnmzswqgq8ds0fkk";
+
+      meta = with lib; {
+        description = "A modern editor with a backend written in Rust";
+        homepage = https://github.com/xi-editor/xi-editor;
+        license = licenses.asl20;
+        maintainers = with maintainers; [ dtzWill ];
+        platforms = platforms.all;
+      };
+    };
+    wrapXiFrontendHook = callPackage ./wrapper.nix { };
+
+    gxi = callPackage ./gxi { };
+    kod = callPackage ./kod { };
+    xi-term = callPackage ./xi-term { };
+  };
+in self
diff --git a/pkgs/applications/editors/xi/gxi/default.nix b/pkgs/applications/editors/xi/gxi/default.nix
new file mode 100644
index 000000000000..4f23b1b9fb48
--- /dev/null
+++ b/pkgs/applications/editors/xi/gxi/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, rustPlatform, cmake, pkgconfig, freetype, gtk3, wrapGAppsHook, wrapXiFrontendHook }:
+
+rustPlatform.buildRustPackage rec {
+  name = "gxi-unstable-${version}";
+  version = "2018-08-27";
+  
+  src = fetchFromGitHub {
+    owner = "bvinc";
+    repo = "gxi";
+    rev = "a35d2cf6c5f1ac71387caf6fc33f158454a89f25";
+    sha256 = "1yg9mglxssavmcyvi38mjsmzsgrls2ridnphvwrxgzgnw7293wav";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig freetype ];
+
+  buildInputs = [
+    gtk3
+    wrapGAppsHook
+    wrapXiFrontendHook
+  ];
+
+  cargoSha256 = "0v72s58g0v69gpja8n0sxzpc821849p6q53pmyasbrnjhyh51nxw";
+
+  postInstall = "wrapXiFrontend $out/bin/*";
+
+  meta = with stdenv.lib; {
+    description = "GTK frontend for the xi text editor, written in rust";
+    homepage = https://github.com/bvinc/gxi;
+    license = licenses.mit;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/editors/xi/kod/default.nix b/pkgs/applications/editors/xi/kod/default.nix
new file mode 100644
index 000000000000..e6362f18338a
--- /dev/null
+++ b/pkgs/applications/editors/xi/kod/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoPackage, fetchFromGitHub, wrapXiFrontendHook }:
+
+buildGoPackage rec {
+  bname = "kod";
+  name = "kod-unstable-${version}";
+  version = "2018-10-16";
+  rev = "146fef39a44868c01ba4cb2b1a2ba18a90f1df06";
+
+  goPackagePath = "github.com/linde12/kod";
+
+  src = fetchFromGitHub {
+    owner = "linde12";
+    repo = "kod";
+    inherit rev;
+    sha256 = "0lavfivwlk1ga0xf237dxmdax06gs030a005xx1rdy1a3sy77bdg";
+  };
+
+  goDeps = ./deps.nix;
+
+  buildInputs = [ wrapXiFrontendHook ];
+
+  postInstall = "wrapXiFrontend $bin/bin/*";
+
+  meta = with lib; {
+    description = "terminal text editor written in Go, using xi-editor as backend";
+    homepage = https://github.com/linde12/kod;
+    license = licenses.mit;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/editors/xi/kod/deps.nix b/pkgs/applications/editors/xi/kod/deps.nix
new file mode 100644
index 000000000000..26ed4dbced8c
--- /dev/null
+++ b/pkgs/applications/editors/xi/kod/deps.nix
@@ -0,0 +1,48 @@
+# file generated from Gopkg.lock using dep2nix (https://github.com/nixcloud/dep2nix)
+[
+  {
+    goPackagePath  = "github.com/gdamore/encoding";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gdamore/encoding";
+      rev =  "b23993cbb6353f0e6aa98d0ee318a34728f628b9";
+      sha256 = "0d7irqpx2fa9vkxgkhf04yiwazsm10fxh0yk86x5crflhph5fv8a";
+    };
+  }
+  {
+    goPackagePath  = "github.com/gdamore/tcell";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gdamore/tcell";
+      rev =  "061d51a604c546b48e92253cb65190d76cecf4c6";
+      sha256 = "0mwlncdhbz0fh4rly0sbrn30ms9vdvqv58dal3viv4alqfrij569";
+    };
+  }
+  {
+    goPackagePath  = "github.com/lucasb-eyer/go-colorful";
+    fetch = {
+      type = "git";
+      url = "https://github.com/lucasb-eyer/go-colorful";
+      rev =  "345fbb3dbcdb252d9985ee899a84963c0fa24c82";
+      sha256 = "0r3llqdc6vf6i76q7v8yrw7f9r39r7ij739w7agx0xfwvq7g3rmj";
+    };
+  }
+  {
+    goPackagePath  = "github.com/mattn/go-runewidth";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-runewidth";
+      rev =  "9e777a8366cce605130a531d2cd6363d07ad7317";
+      sha256 = "0vkrfrz3fzn5n6ix4k8s0cg0b448459sldq8bp4riavsxm932jzb";
+    };
+  }
+  {
+    goPackagePath  = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev =  "f21a4dfb5e38f5895301dc265a8def02365cc3d0";
+      sha256 = "0r6x6zjzhr8ksqlpiwm5gdd7s209kwk5p4lw54xjvz10cs3qlq19";
+    };
+  }
+]
\ No newline at end of file
diff --git a/pkgs/applications/editors/xi/wrapper.nix b/pkgs/applications/editors/xi/wrapper.nix
new file mode 100644
index 000000000000..261681ad3d54
--- /dev/null
+++ b/pkgs/applications/editors/xi/wrapper.nix
@@ -0,0 +1,13 @@
+{ lib, makeSetupHook, writeScript, makeWrapper, xi-core }:
+
+makeSetupHook {
+  name = "wrapXiFrontend-hook";
+  deps = [ makeWrapper ]; 
+} (writeScript "wrapXiFrontend" ''
+  wrapXiFrontend() {
+    for x in "$@"; do
+      wrapProgram "$x" \
+        --prefix PATH : ${lib.makeBinPath [ xi-core ]}
+    done
+  }
+'')
diff --git a/pkgs/applications/editors/xi/xi-term/default.nix b/pkgs/applications/editors/xi/xi-term/default.nix
new file mode 100644
index 000000000000..87cad27de67f
--- /dev/null
+++ b/pkgs/applications/editors/xi/xi-term/default.nix
@@ -0,0 +1,28 @@
+{ lib, rustPlatform, fetchFromGitHub, wrapXiFrontendHook }:
+
+rustPlatform.buildRustPackage rec {
+  name = "xi-term-${version}";
+  version = "2018-10-13";
+
+  src = fetchFromGitHub {
+    owner = "xi-frontend";
+    repo = "xi-term";
+    rev = "8a57bea757294a12df9d3ec81ae1319bd0e288cd";
+    sha256 = "0sn1jm6hx5dbxmpvgzkwcl6vxl826lk7vnbggxd64zbnhjyijdj8";
+  };
+
+  cargoSha256 = "1h49j2r5bh1rjqmss6ccivc2x0ndmamqqzhi6kd02vgrv8jnwxg1";
+
+  buildInputs = [ wrapXiFrontendHook ];
+
+  postInstall = "wrapXiFrontend $out/bin/*";
+
+  meta = with lib; {
+    description = "A terminal frontend for Xi";
+    homepage = https://github.com/xi-frontend/xi-term;
+    license = licenses.mit;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0ac63a3e975..1498f3be1460 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19695,7 +19695,12 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
+
+  inherit (callPackages ../applications/editors/xi { })
+    gxi
+    kod
+    xi-core
+    xi-term;
 
   xen = xenPackages.xen-vanilla;
   xen-slim = xenPackages.xen-slim;
