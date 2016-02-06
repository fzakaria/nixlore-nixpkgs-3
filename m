From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli_visualizer: init at 06-02-2016
Date: Sat, 06 Feb 2016 21:27:09 +0000
Message-ID: <12853.patch.9734d7a1b1d2@nixpkgs.nixlore.dev>
In-Reply-To: <12853@nixpkgs.nixlore.dev>
References: <12853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12853/commits/9734d7a1b1d2d31d9822c5025207715a56e12f41
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cli_visualizer/default.nix           | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/cli_visualizer/default.nix

diff --git a/pkgs/applications/misc/cli_visualizer/default.nix b/pkgs/applications/misc/cli_visualizer/default.nix
new file mode 100644
index 000000000000..0a4e70d184bd
--- /dev/null
+++ b/pkgs/applications/misc/cli_visualizer/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, fftw, ncurses }:
+
+stdenv.mkDerivation rec {
+  version = "06-02-2016";
+  name = "cli_visualizer-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/dpayne/cli-visualizer.git";
+    rev = "bc0104eb57e7a0b3821510bc8f93cf5d1154fa8e";
+    sha256 = "7b0c69a16b4854149522e2d0ec544412fb368cecba771d1e9481330ed86c8cb7";
+  };
+
+  buildInputs = [ fftw ncurses ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp build/vis $out/bin/vis
+  '';
+
+  meta = {
+    homepage = "https://github.com/dpayne/cli-visualizer";
+    description = "CLI based audio visualizer";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16a90aab7c7b..ba7861db739f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -790,6 +790,8 @@ let
 
   cli53 = callPackage ../tools/admin/cli53 { };
 
+  cli_visualizer = callPackage ../applications/misc/cli_visualizer { };
+
   cloud-init = callPackage ../tools/virtualization/cloud-init { };
 
   clib = callPackage ../tools/package-management/clib { };
