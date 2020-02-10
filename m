From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] libfabric: init at 1.9.0
Date: Mon, 10 Feb 2020 22:31:10 +0000
Message-ID: <79771.patch.b5bb4c12516c@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/b5bb4c12516c4943fd78717f05aa2ae8a1dc1b00
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfabric/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/libfabric/default.nix

diff --git a/pkgs/development/libraries/libfabric/default.nix b/pkgs/development/libraries/libfabric/default.nix
new file mode 100644
index 000000000000..90ed7fa3e931
--- /dev/null
+++ b/pkgs/development/libraries/libfabric/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, libevent, buildEnv, autoreconfHook, rdma-core }:
+
+let
+
+  version = "1.9.0";
+
+in stdenv.mkDerivation rec {
+  pname = "libfabric";
+  inherit version;
+
+  src = with stdenv.lib.versions; fetchurl {
+    url = "https://github.com/ofiwg/libfabric/archive/v${version}.tar.gz";
+    sha256 = "0jmvvfny347sa9zbsfgmdqxrnsiq14j7kja135zym0l9d813fxdj";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = with stdenv; lib.optionals isLinux [ rdma-core ];
+
+  configureFlags = [
+    "--disable-fast-install"
+# TODO: build with TrueScale/OmniPath support
+#   "--enable-psm=yes"
+#   "--enable-psm2=yes"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://ofiwg.github.io/libfabric/;
+    description = "The Open Fabrics Interfaces (OFI) is a framework focused on exporting fabric communication services to applications.";
+    maintainers = with maintainers; [ ikervagyok ];
+    license = with licenses; [ bsd2 gpl2 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 125f9e698e4a..113c0b44a29a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5980,6 +5980,8 @@ in
 
   rtmidi = callPackage ../development/libraries/audio/rtmidi { };
 
+  libfabric = callPackage ../development/libraries/libfabric { };
+
   openmpi = callPackage ../development/libraries/openmpi { };
 
   openmodelica = callPackage ../applications/science/misc/openmodelica { };
