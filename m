From: "Haley Clark" <gmail.com@hdeanclark>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Ygor: init at 20200415
Date: Thu, 16 Apr 2020 00:18:02 +0000
Message-ID: <85339.patch.0080c0b812be@nixpkgs.nixlore.dev>
In-Reply-To: <85339@nixpkgs.nixlore.dev>
References: <85339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85339/commits/0080c0b812bec6457a44be521678a8a05ef96386
X-GitHub-Login: hdclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial packaging in preparation for forthcoming application.
---
 maintainers/maintainer-list.nix             |  6 ++
 pkgs/development/libraries/ygor/default.nix | 67 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/libraries/ygor/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8b957227c81..16c40b5a72e5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2988,6 +2988,12 @@
     githubId = 1498782;
     name = "Jesse Haber-Kucharsky";
   };
+  halclark = {
+    email = "gmail.com@hdeanclark";
+    github = "hdclark";
+    githubId = 934858;
+    name = "Haley Clark";
+  };
   hamhut1066 = {
     email = "github@hamhut1066.com";
     github = "moredhel";
diff --git a/pkgs/development/libraries/ygor/default.nix b/pkgs/development/libraries/ygor/default.nix
new file mode 100644
index 000000000000..63cfe368de36
--- /dev/null
+++ b/pkgs/development/libraries/ygor/default.nix
@@ -0,0 +1,67 @@
+
+{ stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, boost
+, gsl
+, eigen
+, gnuplot
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ygor";
+  version = "20200415.1";
+
+  src = fetchFromGitHub {
+    owner = "hdclark";
+    repo = "ygor";
+
+    # Reminder: the sha256 hash can be computed via:
+    #  nix-prefetch-url --unpack "https://github.com/hdclark/ygor/archive/${rev}.tar.gz"
+    #
+    rev = "eeedfb6a8ac4092f7391f1f7530b72ff5cf3c1e9";
+    sha256 = "1x0mcamy74bk4fbv27ainxar0wwx6k57i0x7vy0m4dcx56j0rl8j";
+  };
+
+  nativeBuildInputs = [ 
+    cmake 
+    pkg-config 
+  ];
+
+  buildInputs = [ 
+    boost
+    gsl
+    eigen
+    gnuplot
+  ];
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release"
+                 "-DWITH_LINUX_SYS=ON"
+                 "-DWITH_EIGEN=ON"
+                 "-DWITH_GNU_GSL=ON"
+                 "-DWITH_BOOST=ON" ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Support library with scientific emphasis";
+    longDescription = ''
+      Ygor was written to factor common code amongst a handful of disparate projects.
+
+      Most, but not all of Ygor's routines are focused on scientific or mathematic
+      applications. These routines will grow, be replaced, be updated, and may even
+      disappear when their functionality is superceded by new features in the
+      language/better libraries/etc. However, many of these routines are not broadly
+      useful enough for a project like Boost to include, and many are not
+      comprehensive enough to be submitted to more mature projects. The routines in
+      this library were all developed for specific projects with specific needs, but
+      which may (have) become useful for other projects.
+    '';
+    homepage    = "http://halclark.ca";
+    license     = stdenv.lib.licenses.gpl3Plus;
+    platforms   = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ halclark ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0771c887105c..c84229d9c9e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14984,6 +14984,8 @@ in
 
   ydotool = callPackage ../tools/wayland/ydotool { };
 
+  ygor = callPackage ../development/libraries/ygor { };
+
   yojimbo = callPackage ../development/libraries/yojimbo { };
 
   yubioath-desktop = libsForQt5.callPackage ../applications/misc/yubioath-desktop { };
