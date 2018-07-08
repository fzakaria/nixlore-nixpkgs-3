From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP: lots of new guile modules for guix
Date: Sun, 08 Jul 2018 14:36:09 +0000
Message-ID: <43221.patch.9450fdbd7b77@nixpkgs.nixlore.dev>
In-Reply-To: <43221@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221/commits/9450fdbd7b77b56e69a4b17788c9bb8f012d457d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-bytestructures/default.nix          | 26 ++++++++++
 .../guile-modules/guile-git/default.nix       | 33 +++++++++++++
 .../guile-modules/guile-json/default.nix      | 22 +++++++++
 .../guile-modules/guile-sqlite3/default.nix   | 30 ++++++++++++
 .../guile-modules/guile-ssh/default.nix       | 47 +++++++++++++++++++
 .../guile-modules/mkGuileModule/default.nix   | 34 ++++++++++++++
 .../guile-modules/mkGuileModule/setup-hook.sh |  7 +++
 pkgs/top-level/all-packages.nix               | 12 +++++
 8 files changed, 211 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-bytestructures/default.nix
 create mode 100644 pkgs/development/guile-modules/guile-git/default.nix
 create mode 100644 pkgs/development/guile-modules/guile-json/default.nix
 create mode 100644 pkgs/development/guile-modules/guile-sqlite3/default.nix
 create mode 100644 pkgs/development/guile-modules/guile-ssh/default.nix
 create mode 100644 pkgs/development/guile-modules/mkGuileModule/default.nix
 create mode 100644 pkgs/development/guile-modules/mkGuileModule/setup-hook.sh

diff --git a/pkgs/development/guile-modules/guile-bytestructures/default.nix b/pkgs/development/guile-modules/guile-bytestructures/default.nix
new file mode 100644
index 000000000000..2050473d8559
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-bytestructures/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, mkGuileModule
+, fetchFromGitHub
+, libffi
+, libgit2
+}:
+
+mkGuileModule rec {
+  pname = "guile-bytestructures";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "TaylanUB";
+    repo = "scheme-bytestructures";
+    rev = "v${version}";
+    sha256 = "1wf7b2kwhbijc6ppbh56skcfz29ra72ahf7q5i438bdg0ns3jl7b";
+  };
+
+  meta = with lib; {
+    description = "Structured access library to bytevector contents for Guile";
+    homepage = "https://github.com/TaylanUB/scheme-bytestructures";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = platforms.gnu ++ platforms.linux;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
new file mode 100644
index 000000000000..edb671c22c67
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, mkGuileModule
+, fetchFromGitLab
+, guile-bytestructures
+, libffi
+, libgit2
+}:
+
+mkGuileModule rec {
+  pname = "guile-git";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1z3awa3i5il08dl2swbnli2j7cawdpray11zx4844j27bxqddcs2";
+  };
+
+  buildInputs = [
+    guile-bytestructures
+    libffi
+    libgit2
+  ];
+
+  meta = with lib; {
+    description = "guile bindings of libgit2";
+    homepage = "https://gitlab.com/guile-git/guile-git";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = platforms.gnu ++ platforms.linux;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
new file mode 100644
index 000000000000..938c3a3b3610
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-json/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, mkGuileModule
+, fetchurl
+}:
+
+mkGuileModule rec {
+  pname = "guile-json";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "0ls4bws560kkpxvinagsfxpflf1hpapy77fin2khxamcr6fvkl7y";
+  };
+
+  meta = with lib; {
+    description = "sqlite3 bindings for Guile";
+    homepage = "https://notabug.org/civodul/guile-sqlite3";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = platforms.gnu ++ platforms.linux;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
new file mode 100644
index 000000000000..c9f353f6aa35
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-sqlite3/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, mkGuileModule
+, fetchgit
+, libffi
+, sqlite
+}:
+
+mkGuileModule rec {
+  pname = "guile-sqlite3";
+  version = "0.1.0";
+
+  src = fetchgit {
+    url = "https://notabug.org/civodul/${pname}.git";
+    rev = "v${version}";
+    sha256 = "1nv8j7wk6b5n4p22szyi8lv8fs31rrzxhzz16gyj8r38c1fyp9qp";
+  };
+
+  buildInputs = [
+    libffi
+    sqlite
+  ];
+
+  meta = with lib; {
+    description = "sqlite3 bindings for Guile";
+    homepage = "https://notabug.org/civodul/guile-sqlite3";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = platforms.gnu ++ platforms.linux;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
new file mode 100644
index 000000000000..133460ddede9
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-ssh/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchFromGitHub
+, autoreconfHook
+, guile
+, libffi
+, libssh
+, which
+, pkgconfig
+, texinfo
+ }:
+
+let
+  name = "guile-ssh-${version}";
+  version = "0.11.3";
+in stdenv.mkDerivation {
+  inherit name;
+
+  src = fetchFromGitHub {
+    owner = "artyom-poptsov";
+    repo = "guile-ssh";
+    rev = "v${version}";
+    sha256 = "03bv3hwp2s8f0bqgfjaan9jx4dyab0abv27n2zn2g0izlidv0vl6";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkgconfig
+    which
+    texinfo
+  ];
+
+  buildInputs = [
+    guile
+    libffi
+    libssh
+  ];
+
+  preConfigure = ''
+    configureFlags="$configureFlags --with-guilesitedir=$out/share/guile/site"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "a library that provides access to the SSH protocol for GNU Guile programs";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = platforms.gnu ++ platforms.linux;
+  };
+}
diff --git a/pkgs/development/guile-modules/mkGuileModule/default.nix b/pkgs/development/guile-modules/mkGuileModule/default.nix
new file mode 100644
index 000000000000..8df58d0ed534
--- /dev/null
+++ b/pkgs/development/guile-modules/mkGuileModule/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, guile
+, autoreconfHook
+, pkgconfig
+, texinfo
+ }@default:
+
+{ pname
+, version
+, src
+, meta
+, buildInputs ? []
+, guile ? default.guile
+}:
+
+stdenv.mkDerivation {
+  inherit src meta;
+
+  name = "${pname}-${version}";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkgconfig
+    texinfo
+  ];
+
+  buildInputs = [
+    guile
+  ] ++ buildInputs;
+
+  #setupHook = ./setup-hook.sh;
+}
+
+
diff --git a/pkgs/development/guile-modules/mkGuileModule/setup-hook.sh b/pkgs/development/guile-modules/mkGuileModule/setup-hook.sh
new file mode 100644
index 000000000000..7d3b39163e89
--- /dev/null
+++ b/pkgs/development/guile-modules/mkGuileModule/setup-hook.sh
@@ -0,0 +1,7 @@
+addGuilePath() {
+    addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+    # FIXME: parameterize "2.2"
+    addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/2.2/site-ccache"
+}
+
+addEnvHooks "$targetOffset" addGuilePath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e8285db1aab..c045b80ba404 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7653,12 +7653,24 @@ with pkgs;
 
   jython = callPackage ../development/interpreters/jython {};
 
+  mkGuileModule = callPackage ../development/guile-modules/mkGuileModule {};
+
   guile-cairo = callPackage ../development/guile-modules/guile-cairo {
     guile = guile_2_0;
   };
 
   guile-fibers = callPackage ../development/guile-modules/guile-fibers { };
 
+  guile-sqlite3 = callPackage ../development/guile-modules/guile-sqlite3 { };
+
+  guile-json = callPackage ../development/guile-modules/guile-json { };
+
+  guile-ssh = callPackage ../development/guile-modules/guile-ssh { };
+
+  guile-bytestructures = callPackage ../development/guile-modules/guile-bytestructures { };
+
+  guile-git = callPackage ../development/guile-modules/guile-git { };
+
   guile-gnome = callPackage ../development/guile-modules/guile-gnome {
     gconf = gnome2.GConf;
     guile = guile_2_0;
