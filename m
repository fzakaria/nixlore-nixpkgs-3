From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cglm: init at 0.6.0
Date: Fri, 08 Nov 2019 06:16:43 +0000
Message-ID: <73019.patch.fda74d97d59c@nixpkgs.nixlore.dev>
In-Reply-To: <73019@nixpkgs.nixlore.dev>
References: <73019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73019/commits/fda74d97d59c073720e71cdf25eba22fdf013d69
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cglm/default.nix | 29 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/cglm/default.nix

diff --git a/pkgs/development/libraries/cglm/default.nix b/pkgs/development/libraries/cglm/default.nix
new file mode 100644
index 000000000000..3dadf8e8b825
--- /dev/null
+++ b/pkgs/development/libraries/cglm/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub
+, pkgconfig, autoconf, automake, libtool }:
+
+stdenv.mkDerivation rec {
+  version = "0.6.0";
+  pname = "cglm";
+
+  src = fetchFromGitHub {
+    owner = "recp";
+    repo = "cglm";
+    rev = "v${version}";
+    sha256 = "02z6zpdgli43y9bh9an643w5vxgn89kk2771zk5mdl6hdk45yzkq";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ autoconf automake libtool ];
+  enableParallelBuilding = true;
+  preConfigure = ''
+    chmod +x ./autogen.sh
+    ./autogen.sh
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Highly Optimized Graphics Math (glm) for C";
+    homepage = "https://github.com/recp/cglm";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5476aea81a19..65729c386c6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10676,6 +10676,8 @@ in
 
   cgui = callPackage ../development/libraries/cgui {};
 
+  cglm = callPackage ../development/libraries/cglm { };
+
   check = callPackage ../development/libraries/check {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
