From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] guix: init at 0.15.0
Date: Sun, 08 Jul 2018 14:36:10 +0000
Message-ID: <43221.patch.b17e81842042@nixpkgs.nixlore.dev>
In-Reply-To: <43221@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221/commits/b17e818420424ad5f9e613003c645f5370534159
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/guix/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/package-management/guix/default.nix

diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
new file mode 100644
index 000000000000..77c741b02480
--- /dev/null
+++ b/pkgs/tools/package-management/guix/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchurl
+, autoreconfHook
+, git
+, gnumake
+, gnutls
+, guile
+, guile-git
+, guile-json
+, guile-sqlite3
+, lbzip2
+, libgcrypt
+, nix
+, pkgconfig
+, zlib
+}:
+let
+  guile-gnutls = gnutls.override { guileBindings = true; };
+in
+stdenv.mkDerivation rec {
+  name = "guix-${version}";
+  version = "0.15.0";
+
+  src = fetchurl {
+    url = "https://alpha.gnu.org/gnu/guix/guix-${version}.tar.gz";
+    sha256 = "07fbjgqb5hg2b9s5z2sg1g4fqfrap5x6jxkdah0i5qbgip9p45ap";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkgconfig
+  ];
+
+  buildInputs = [
+    git
+    gnumake
+    guile
+    guile-git
+    guile-json
+    guile-sqlite3
+    guile-gnutls
+    lbzip2
+    libgcrypt
+    nix
+    zlib
+  ];
+
+  preConfigure = ''
+    env | grep GUILE
+    echo DDDDDDDDDDDDDDDDDDDDDEBUGGGGGGGG
+    guile -c '(display %load-path) (newline)'
+    echo DDDDDDDDDDDDDDDDDDDDDEBUGGGGGGGG
+    guile -c '(display %load-compiled-path) (newline)'
+  '';
+
+
+
+  # Already provided by the nix-daemon
+  configureFlags = [ "--disable-daemon" ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c045b80ba404..e85a2fc0137f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17381,6 +17381,8 @@ with pkgs;
 
   plank = callPackage ../applications/misc/plank { };
 
+  guix = callPackage ../tools/package-management/guix {};
+
   planner = callPackage ../applications/office/planner { };
 
   playonlinux = callPackage ../applications/misc/playonlinux {
