From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] guile-git: init at 0.3.0
Date: Sun, 09 Feb 2020 19:40:06 +0000
Message-ID: <79650.patch.67cc18f20cb7@nixpkgs.nixlore.dev>
In-Reply-To: <79650@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650/commits/67cc18f20cb79f17b669fa3e7498e53ea7921551
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-git/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-git/default.nix

diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
new file mode 100644
index 000000000000..4c43d8f0328e
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitLab, autoreconfHook, pkgconfig, texinfo
+, guile, guile-bytestructures, libgit2
+}:
+stdenv.mkDerivation rec {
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
+  GUILE_AUTO_COMPILE = 0;
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig texinfo ];
+  buildInputs = [ guile libgit2 ];
+  propagatedBuildInputs = [ guile-bytestructures ];
+
+  meta = with stdenv.lib; {
+    description = "Guile bindings to libgit2";
+    homepage = "https://gitlab.com/guile-git/guile-git";
+    license = with licenses; [ gpl2Plus lgpl3Plus] ;
+    maintainers = with maintainers; [ johnazoidberg ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a90ee4b8bc3..7b255f5c0da6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9562,6 +9562,8 @@ in
 
   guile-gcrypt = callPackage ../development/guile-modules/guile-gcrypt { };
 
+  guile-git = callPackage ../development/guile-modules/guile-git { };
+
   guile-lib = callPackage ../development/guile-modules/guile-lib { };
 
   guile-json = callPackage ../development/guile-modules/guile-json { };
