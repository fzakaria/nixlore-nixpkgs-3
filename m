From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] ucx: init at 1.7.0
Date: Mon, 10 Feb 2020 22:31:12 +0000
Message-ID: <79771.patch.aa6a547b3b33@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/aa6a547b3b3301eda1f852b80a15a3469bdce889
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ucx/default.nix | 38 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/ucx/default.nix

diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
new file mode 100644
index 000000000000..00dc968c4868
--- /dev/null
+++ b/pkgs/development/libraries/ucx/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, libevent, buildEnv, autoreconfHook, numactl, libbfd, rdma-core, pkgconfig }:
+
+let
+
+  version = "1.7.0";
+
+in stdenv.mkDerivation rec {
+  pname = "ucx";
+  inherit version;
+
+  src = with stdenv.lib.versions; fetchurl {
+    url = "https://github.com/openucx/ucx/archive/v${version}.tar.gz";
+    sha256 = "11qinn1h8h9l9hwbxsvr6kvjpjsiz6xic0f95xj0dqchd51v5n6p";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = with stdenv; [ libbfd ]
+    ++ lib.optionals isLinux [ numactl rdma-core ];
+
+  configureFlags = with stdenv; [
+    "--disable-fast-install"
+    "--enable-compiler-opt=3"
+    "--enable-mt"
+  ] ++ lib.optionals isLinux [
+    "--with-rdmacm=${rdma-core}"
+    "--with-verbs=${rdma-core}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://openucx.readthedocs.io/en/master/;
+    description = "Open source UCX implementation";
+    maintainers = with maintainers; [ ikervagyok ];
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 113c0b44a29a..c142addd85d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5984,6 +5984,8 @@ in
 
   openmpi = callPackage ../development/libraries/openmpi { };
 
+  ucx = callPackage ../development/libraries/ucx { };
+
   openmodelica = callPackage ../applications/science/misc/openmodelica { };
 
   qarte = libsForQt5.callPackage ../applications/video/qarte { };
