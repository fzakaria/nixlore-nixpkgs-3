From: "medovuxa" <medovuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde2-decoration: init at 2017-03-15
Date: Fri, 29 Dec 2017 16:36:31 +0000
Message-ID: <33173.patch.99770e785a9d@nixpkgs.nixlore.dev>
In-Reply-To: <33173@nixpkgs.nixlore.dev>
References: <33173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33173/commits/99770e785a9ddb90a42e72f5226545e7b7c7d3e5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/kde2/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/misc/themes/kde2/default.nix

diff --git a/pkgs/misc/themes/kde2/default.nix b/pkgs/misc/themes/kde2/default.nix
new file mode 100644
index 000000000000..1d281b3ac90d
--- /dev/null
+++ b/pkgs/misc/themes/kde2/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub
+, cmake, extra-cmake-modules
+, qtbase, kcoreaddons, kdecoration }:
+
+let
+  version = "2017-03-15";
+in stdenv.mkDerivation rec {
+  name = "kde2-decoration-${version}";
+
+  src = fetchFromGitHub {
+    owner = "repos-holder";
+    repo = "kdecoration2-kde2";
+    rev = "2a9cf18ac0646b3532d4db2dd28bd73c4c229783";
+    sha256 = "0kilw6sd3blvm6gx9w4w5ivkjfxlv6wnyivw46pwwvhgxqymkbxk";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake extra-cmake-modules ];
+
+  buildInputs = [ qtbase kcoreaddons kdecoration ];
+
+  meta = with stdenv.lib; {
+    description = "KDE 2 window decoration ported to Plasma 5";
+    homepage = src.meta.homepage;
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0780d69af1..8f110a130a0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2930,6 +2930,8 @@ with pkgs;
 
   kdbplus = callPackage_i686 ../applications/misc/kdbplus { };
 
+  kde2-decoration = libsForQt5.callPackage ../misc/themes/kde2 { };
+
   keepalived = callPackage ../tools/networking/keepalived { };
 
   kexectools = callPackage ../os-specific/linux/kexectools { };
