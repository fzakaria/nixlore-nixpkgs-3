From: "Okina Matara" <okinan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lokinet: init at 0.8.1
Date: Fri, 20 Sep 2019 23:50:24 +0000
Message-ID: <69175.patch.ff4d63002488@nixpkgs.nixlore.dev>
In-Reply-To: <69175@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175/commits/ff4d630024885d1d782a90990fa858de94790934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/lokinet/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/lokinet/default.nix

diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
new file mode 100644
index 000000000000..966ace5694ee
--- /dev/null
+++ b/pkgs/applications/networking/p2p/lokinet/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, libuv, libsodium, unbound, zeromq
+, sqlite, openssl, libevent, systemd, loki-mq }:
+
+stdenv.mkDerivation rec {
+  pname = "lokinet";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "loki-project";
+    repo = "loki-network";
+    rev = "v${version}";
+    sha256 = "186g8d5lzm5gif4vxcxxb4vq98nbscbw9803zpif5dlik80mgwal";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [
+    libuv libsodium unbound zeromq sqlite openssl libevent systemd loki-mq
+  ];
+  cmakeFlags = [ "-DWITH_LTO=OFF" ];
+
+  meta = with stdenv.lib; {
+    description = "Anonymous, decentralized and IP based overlay network for the internet";
+    homepage = "https://lokinet.org/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ chiiruno ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 120a85f27b0f..938976b94b3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22177,6 +22177,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
     portaudio = null;
   };
 
+  lokinet = callPackage ../applications/networking/p2p/lokinet { };
+
   loxodo = callPackage ../applications/misc/loxodo { };
 
   lsd2dsl = libsForQt514.callPackage ../applications/misc/lsd2dsl { };
