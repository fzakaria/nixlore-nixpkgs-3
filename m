From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grim: init at 61df6f0a9531520c898718874c460826bc7e2b42
Date: Sun, 04 Nov 2018 19:18:24 +0000
Message-ID: <49761.patch.6bbd41d51652@nixpkgs.nixlore.dev>
In-Reply-To: <49761@nixpkgs.nixlore.dev>
References: <49761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49761/commits/6bbd41d5165265bbc3e789ceff9e219ddbfe8e2e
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
index 82ce5ef79995..20d4a57ac41d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22859,4 +22859,6 @@ with pkgs;
   };
 
   slurp = callPackage ../applications/misc/slurp {};
+
+  grim = callPackage ../applications/misc/grim {};
 }
