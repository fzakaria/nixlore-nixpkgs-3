From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libtbb: init at 2018_U1
Date: Sat, 21 Oct 2017 14:33:57 +0000
Message-ID: <30653.patch.d4b5397101ad@nixpkgs.nixlore.dev>
In-Reply-To: <30653@nixpkgs.nixlore.dev>
References: <30653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30653/commits/d4b5397101ad89ef42864f7231de548df30a90fc
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtbb/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/libtbb/default.nix

diff --git a/pkgs/development/libraries/libtbb/default.nix b/pkgs/development/libraries/libtbb/default.nix
new file mode 100644
index 000000000000..731aaaf15568
--- /dev/null
+++ b/pkgs/development/libraries/libtbb/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, tree }: 
+
+stdenv.mkDerivation rec {
+  name = "libtbb-${version}";
+  version = "2018_U1";
+
+  src = fetchFromGitHub {
+    owner = "01org";
+    repo = "tbb";
+    rev = "${version}";
+    sha256 = "1lygz07va6hsv2vlx9zwz5d2n81rxsdhmh0pqxgj8n1bvb1rp0qw";
+  };
+
+  buildInputs = [ tree ];
+
+  installPhase = ''
+    mkdir -p "$out"/usr/include "$out"/lib
+    install -m755 build/linux_*/*.so* "$out"/lib/
+    cp -a include/tbb "$out"/usr/include/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.threadingbuildingblocks.org/";
+    description = "High level abstract threading library";
+    platforms = platforms.unix;
+    license = licenses.apache2;
+    maintainers = with maintainers; [ dizfer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ca4b33ecf36..3a0a8aea2f5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3119,6 +3119,8 @@ with pkgs;
 
   libsrs2 = callPackage ../development/libraries/libsrs2 { };
 
+  libtbb = callPackage ../development/libraries/libtbb { };
+
   libtermkey = callPackage ../development/libraries/libtermkey { };
 
   libtelnet = callPackage ../development/libraries/libtelnet { };
