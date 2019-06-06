From: "Sebastian Graf" <sgraf1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glrnvim: init at 0.1.1
Date: Thu, 06 Jun 2019 22:12:23 +0000
Message-ID: <62785.patch.03804014a830@nixpkgs.nixlore.dev>
In-Reply-To: <62785@nixpkgs.nixlore.dev>
References: <62785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62785/commits/03804014a83062c6f31f410f27affd3d50cadf46
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/glrnvim/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/editors/neovim/glrnvim/default.nix

diff --git a/pkgs/applications/editors/neovim/glrnvim/default.nix b/pkgs/applications/editors/neovim/glrnvim/default.nix
new file mode 100644
index 000000000000..73859cfd85e6
--- /dev/null
+++ b/pkgs/applications/editors/neovim/glrnvim/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, rustPlatform, makeWrapper, alacritty, neovim }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "glrnvim";
+  version = "0.1.1";
+
+  src = builtins.fetchTarball {
+    url = "https://github.com/beeender/${pname}/archive/v${version}.tar.gz";
+    sha256 = "11cp2vp9q9i9bhxv4s968m1gwsaj3wlj7gibxdk21wy72r5f6g6z";
+  };
+
+  cargoSha256 = "1kcbfbkbks0kcibynrdiwxym9gj0kanfblbs65wpys96q7axy53s";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/glrnvim \
+      --prefix PATH : ${stdenv.lib.makeBinPath [alacritty neovim]}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A GPU-accelerated neovim GUI";
+    homepage = https://github.com/beeender/glrnvim;
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = [ maintainers.sgraf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24690d6f108c..545907935291 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20574,6 +20574,8 @@ in
 
   neovim-qt = libsForQt5.callPackage ../applications/editors/neovim/qt.nix { };
 
+  glrnvim = libsForQt5.callPackage ../applications/editors/neovim/glrnvim { };
+
   neovim-remote = callPackage ../applications/editors/neovim/neovim-remote.nix { pythonPackages = python3Packages; };
 
   vis = callPackage ../applications/editors/vis {
