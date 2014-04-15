From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libuv: initial expression
Date: Tue, 15 Apr 2014 02:06:33 +0000
Message-ID: <2265.patch.47f900fc6eb6@nixpkgs.nixlore.dev>
In-Reply-To: <2265@nixpkgs.nixlore.dev>
References: <2265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2265/commits/47f900fc6eb63099a7e0c312e5eebdc0f44dc63d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/0.11.19.nix | 38 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/libuv/0.11.19.nix

diff --git a/pkgs/development/libraries/libuv/0.11.19.nix b/pkgs/development/libraries/libuv/0.11.19.nix
new file mode 100644
index 000000000000..08932504fefc
--- /dev/null
+++ b/pkgs/development/libraries/libuv/0.11.19.nix
@@ -0,0 +1,38 @@
+{ fetchurl, stdenv, automake, libtool, autoconf, glibc }:
+
+let version = "0.11.19";
+in
+stdenv.mkDerivation {
+  name = "libuv-${version}";
+  
+  src = fetchurl {
+    url = "http://libuv.org/dist/v${version}/libuv-v${version}.tar.gz";
+    sha256 = "1brx0dwvw5nc6fmz5ji88l3xp7rjgpkf2yypwdjd8n279hwcpalb";
+  };
+
+  buildInputs = [ automake libtool autoconf glibc ];
+
+  preConfigure = "sh autogen.sh";
+  configureFlags = "--enable-shared --enable-static";
+
+  NIX_CFLAGS_COMPILE = "-fPIC";
+
+  # a file called "libtool" is being created that tries to run 
+  # ldconfig with a bad PATH.
+  preInstall = ''
+    sed -i "s|finish_cmds=\".* ldconfig|finish_cmds=\"${glibc}/sbin/ldconfig|" libtool
+  '';
+
+  postInstall = ''
+    make libuv.pc
+    mkdir -p $out/lib/pkgconfig
+    cp libuv.pc $out/lib/pkgconfig
+  '';
+
+  meta = {
+    description = "Cross-platform asychronous I/O";
+    homepage = http://libuv.org;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.emery ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b062a1a3a1fc..c8ec00de5899 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5308,6 +5308,8 @@ let
     inherit fetchurl stdenv;
   });
 
+  libuv01119 = callPackage ../development/libraries/libuv/0.11.19.nix { };
+
   libyaml = callPackage ../development/libraries/libyaml { };
 
   libyamlcpp = callPackage ../development/libraries/libyaml-cpp { };
