From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim-gtk: init at 0.1.1
Date: Wed, 28 Feb 2018 06:49:48 +0000
Message-ID: <36109.patch.16c910d8ad8f@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109/commits/16c910d8ad8f6313d9a88190c4b3b0af6bca110d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovim ui that supports ligatures.
---
 .../editors/neovim/neovim-gtk.nix             | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/editors/neovim/neovim-gtk.nix

diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
new file mode 100644
index 000000000000..c61aaa459e07
--- /dev/null
+++ b/pkgs/applications/editors/neovim/neovim-gtk.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub, rustPlatform
+, gtk3
+, atk
+, pango
+, cairo
+, gdk_pixbuf
+, glib
+, gobjectIntrospection
+}:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "neovim-gtk-${version}";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "daa84";
+    repo = "neovim-gtk";
+    rev = "30b7fc87e1e92ac2bb102fd6af6a960fc75017ac";
+    sha256 = "14yy611b6pgy3qay0g1nnwss66xckz0ljw7ixpsqbwi0imjvda27";
+  };
+
+  propagatedBuildInputs= [
+    gtk3
+    gdk_pixbuf
+    atk
+    pango
+    cairo
+    glib
+    gobjectIntrospection
+  ];
+
+  cargoSha256 = "0zpdsq96xffdcgi4b9s5gj0v0j4riqp0frqwqv8d4sczhlp2yq31";
+
+  meta = with stdenv.lib; {
+    description = "GTK ui for neovim written in rust using gtk-rs bindings. With ligatures support.";
+    homepage = https://github.com/daa84/neovim-gtk;
+    license = with licenses; [ gpl3 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1cfa3463ef3..f133b15198eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18091,6 +18091,8 @@ with pkgs;
 
   neovim-qt = libsForQt5.callPackage ../applications/editors/neovim/qt.nix { };
 
+  neovim-gtk = callPackage ../applications/editors/neovim/neovim-gtk.nix { };
+
   neovim-pygui = pythonPackages.neovim_gui;
 
   neovim-remote = callPackage ../applications/editors/neovim/neovim-remote.nix { pythonPackages = python3Packages; };
