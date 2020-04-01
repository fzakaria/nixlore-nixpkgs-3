From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] guile-git: init at 0.3.0
Date: Wed, 01 Apr 2020 17:07:42 +0000
Message-ID: <84004.patch.e9342c5231b2@nixpkgs.nixlore.dev>
In-Reply-To: <84004@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004/commits/e9342c5231b254e19ff54160ba01c361bd6d5b78
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-git/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-git/default.nix

diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
new file mode 100644
index 000000000000..df25edbf5123
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchFromGitHub, fetchFromGitLab, guile, libgit2
+, autoreconfHook, pkg-config, texinfo
+}:
+
+let
+  bytestructures = stdenv.mkDerivation rec {
+    pname = "scheme-bytestructures";
+    version = "1.0.7";
+
+    src = fetchFromGitHub {
+      owner = "TaylanUB";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "0q0habjiy3h9cigb7q1br9kz6z212dn2ab31f6dgd3rrmsfn5rvb";
+    };
+
+    postConfigure = ''
+      sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
+      sed -i '/godir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;
+    '';
+
+    nativeBuildInputs = [ autoreconfHook pkg-config ];
+    buildInputs = [ guile ];
+  };
+in stdenv.mkDerivation rec {
+  pname = "guile-git";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1s77s70gzfj6h7bglq431kw8l4iknhsfpc0mnvcp4lkhwdcgyn1n";
+  };
+
+  postConfigure = ''
+    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
+    sed -i '/godir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];
+  buildInputs = [ guile ];
+  propagatedBuildInputs = [ libgit2 bytestructures ];
+
+  meta = with stdenv.lib; {
+    description = "Bindings to Libgit2 for GNU Guile";
+    homepage = "https://gitlab.com/guile-git/guile-git";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bqv ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff68cf0b72c0..24b8b2680cbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9698,6 +9698,8 @@ in
 
   guile-gcrypt = callPackage ../development/guile-modules/guile-gcrypt { };
 
+  guile-git = callPackage ../development/guile-modules/guile-git { };
+
   guile-gnome = callPackage ../development/guile-modules/guile-gnome {
     gconf = gnome2.GConf;
     guile = guile_2_0;
