From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slurp: init at 0dbd03991462397eb92bb40af712c837c898ebf1
Date: Sun, 04 Nov 2018 19:18:23 +0000
Message-ID: <49761.patch.3189a918f95f@nixpkgs.nixlore.dev>
In-Reply-To: <49761@nixpkgs.nixlore.dev>
References: <49761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49761/commits/3189a918f95f83210064f6eda147b6cc3bc1319d
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slurp/default.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/slurp/default.nix

diff --git a/pkgs/applications/misc/slurp/default.nix b/pkgs/applications/misc/slurp/default.nix
new file mode 100644
index 000000000000..b44c8f8ad3c4
--- /dev/null
+++ b/pkgs/applications/misc/slurp/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkgconfig, scdoc, cairo
+, wayland, wayland-protocols }:
+
+stdenv.mkDerivation rec {
+  name = "slurp-${version}";
+  version = "0dbd03991462397eb92bb40af712c837c898ebf1";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "slurp";
+    rev = version;
+    sha256 = "0b89ri5h9hg0nqlcrrlyg9zglsgqabn1bs0qd4isdmsq8232davh";
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig scdoc ];
+  buildInputs = [ cairo wayland wayland-protocols ];
+
+  meta = with stdenv.lib; {
+    description = "Select a region in a Wayland compositor";
+    homepage = https://wayland.emersion.fr/slurp;
+    license = licenses.mit;
+    maintainers = with maintainers; [ koral ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03aab60f40d2..82ce5ef79995 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22857,4 +22857,6 @@ with pkgs;
   newlibCross = callPackage ../development/misc/newlib {
     stdenv = crossLibcStdenv;
   };
+
+  slurp = callPackage ../applications/misc/slurp {};
 }
