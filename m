From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grim: init at 61df6f0a9531520c898718874c460826bc7e2b42
Date: Sun, 04 Nov 2018 19:10:25 +0000
Message-ID: <49760.patch.3000cbe5c037@nixpkgs.nixlore.dev>
In-Reply-To: <49760@nixpkgs.nixlore.dev>
References: <49760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49760/commits/3000cbe5c037490be1ee2d6a8f7e9d71cf655680
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/grim/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/grim/default.nix

diff --git a/pkgs/applications/misc/grim/default.nix b/pkgs/applications/misc/grim/default.nix
new file mode 100644
index 000000000000..ad2734dabc32
--- /dev/null
+++ b/pkgs/applications/misc/grim/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkgconfig, scdoc, cairo, libjpeg
+, wayland, wayland-protocols }:
+
+stdenv.mkDerivation rec {
+  name = "grim-${version}";
+  version = "61df6f0a9531520c898718874c460826bc7e2b42";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "grim";
+    rev = version;
+    sha256 = "1n1fd3ash88fp33vyjndwdf77ig6mnws9jxhgjy5ag07l4xv8923";
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig scdoc ];
+  buildInputs = [ cairo wayland wayland-protocols libjpeg ];
+
+  meta = with stdenv.lib; {
+    description = "Grab images from a Wayland compositor";
+    homepage = https://wayland.emersion.fr/grim;
+    license = licenses.mit;
+    maintainers = with maintainers; [ koral ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b30fd1c6dde0..91d3a30cf945 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22774,4 +22774,6 @@ with pkgs;
   tsung = callPackage ../applications/networking/tsung {};
 
   slurp = callPackage ../applications/misc/slurp {};
+
+  grim = callPackage ../applications/misc/grim {};
 }
