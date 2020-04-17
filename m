From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] scheme-bytestructures: init at 1.0.7
Date: Fri, 17 Apr 2020 21:30:42 +0000
Message-ID: <85463.patch.d58fd99ca2ca@nixpkgs.nixlore.dev>
In-Reply-To: <85463@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463/commits/d58fd99ca2ca272cfec922520d9c74b5a88c701f
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/bytestructures/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/guile-modules/bytestructures/default.nix

diff --git a/pkgs/development/guile-modules/bytestructures/default.nix b/pkgs/development/guile-modules/bytestructures/default.nix
new file mode 100644
index 000000000000..000f9f1b1797
--- /dev/null
+++ b/pkgs/development/guile-modules/bytestructures/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, guile
+, autoreconfHook, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "scheme-bytestructures";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "TaylanUB";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0q0habjiy3h9cigb7q1br9kz6z212dn2ab31f6dgd3rrmsfn5rvb";
+  };
+
+  postConfigure = ''
+    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
+    sed -i '/godir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ guile ];
+
+  meta = with stdenv.lib; {
+    description = "Structured access to bytevector contents";
+    homepage = "https://github.com/TaylanUB/scheme-bytestructures";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bqv ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff68cf0b72c0..a7f88fbb7be2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9698,6 +9698,8 @@ in
 
   guile-gcrypt = callPackage ../development/guile-modules/guile-gcrypt { };
 
+  scheme-bytestructures = callPackage ../development/guile-modules/bytestructures { };
+
   guile-gnome = callPackage ../development/guile-modules/guile-gnome {
     gconf = gnome2.GConf;
     guile = guile_2_0;
