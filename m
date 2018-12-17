From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rendersvg: init at 0.7.0
Date: Mon, 17 Dec 2018 12:07:36 +0000
Message-ID: <52433.patch.0913c1ee7b9b@nixpkgs.nixlore.dev>
In-Reply-To: <52433@nixpkgs.nixlore.dev>
References: <52433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52433/commits/0913c1ee7b9b6e5f3b7fb0c31e9002ab22982182
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/rendersvg/default.nix            | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/graphics/rendersvg/default.nix

diff --git a/pkgs/applications/graphics/rendersvg/default.nix b/pkgs/applications/graphics/rendersvg/default.nix
new file mode 100644
index 000000000000..af824dcd4b47
--- /dev/null
+++ b/pkgs/applications/graphics/rendersvg/default.nix
@@ -0,0 +1,49 @@
+{ stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pango,
+  gdk_pixbuf,
+  pkgconfig,
+  qtbase
+}:
+
+rustPlatform.buildRustPackage rec {
+  name = "rendersvg-${version}";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "RazrFalcon";
+    repo = "resvg";
+    rev = "v${version}";
+    sha256 = "1aajrs6alcm8l9b89w9gva6ljyhda803lmdasaw8s8ga76apb729";
+  };
+
+  cargoSha256 = "056cdpd79r6j2vh3h6k8kzlnyvhaqfsfc2igmq2riab2zjfrz1dz";
+
+  nativeBuildInputs = [
+    pkgconfig
+  ];
+
+  buildInputs = [
+    pango
+    gdk_pixbuf
+    qtbase
+  ];
+
+  buildPhase = ''
+    cd tools/rendersvg/
+    cargo build --release --features="qt-backend cairo-backend raqote-backend"
+  '';
+
+  installPhase = ''
+    install -D ../../target/release/rendersvg $out/bin/rendersvg
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A SVG rendering application based on resvg";
+    homepage = https://github.com/RazrFalcon/resvg/tree/master/tools/rendersvg;
+    license = with licenses; [ mpl20 ];
+    maintainers = with maintainers; [ flosse ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b082ccf7c98..2b99ddd9fdc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5719,6 +5719,8 @@ in
 
   renderdoc = libsForQt5.callPackage ../applications/graphics/renderdoc { };
 
+  rendersvg = libsForQt5.callPackage ../applications/graphics/rendersvg { };
+
   replace = callPackage ../tools/text/replace { };
 
   reckon = callPackage ../tools/text/reckon { };
