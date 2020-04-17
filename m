From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] guile-git: init at 0.3.0
Date: Fri, 17 Apr 2020 21:30:43 +0000
Message-ID: <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
In-Reply-To: <85463@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463/commits/53da894468ee240df77ef4f56990c2e036b10486
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-git/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-git/default.nix

diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
new file mode 100644
index 000000000000..5bc79ed7b6ab
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitLab, guile, libgit2, scheme-bytestructures
+, autoreconfHook, pkg-config, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-git";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "guile-git";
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
+  propagatedBuildInputs = [ libgit2 scheme-bytestructures ];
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
index a7f88fbb7be2..a2b9ad943568 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9699,6 +9699,7 @@ in
   guile-gcrypt = callPackage ../development/guile-modules/guile-gcrypt { };
 
   scheme-bytestructures = callPackage ../development/guile-modules/bytestructures { };
+  guile-git = callPackage ../development/guile-modules/guile-git { };
 
   guile-gnome = callPackage ../development/guile-modules/guile-gnome {
     gconf = gnome2.GConf;
