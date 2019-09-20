From: "Okina Matara" <okinan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] loki-mq: init at 1.2.2
Date: Fri, 20 Sep 2019 23:50:23 +0000
Message-ID: <69175.patch.1985620aa708@nixpkgs.nixlore.dev>
In-Reply-To: <69175@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175/commits/1985620aa708cb87a27dd6ebc6cc56444a71870e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/loki-mq/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/libraries/loki-mq/default.nix

diff --git a/pkgs/development/libraries/loki-mq/default.nix b/pkgs/development/libraries/loki-mq/default.nix
new file mode 100644
index 000000000000..ff45238a5d38
--- /dev/null
+++ b/pkgs/development/libraries/loki-mq/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, zeromq, libsodium }:
+
+stdenv.mkDerivation rec {
+  pname = "loki-mq";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "loki-project";
+    repo = "loki-mq";
+    rev = "v${version}";
+    sha256 = "0av1nv6c6vvs9sxyabwb1yhfv8s2myrnhzdlqjw6nf2c0x3bj4x9";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ zeromq libsodium ];
+
+  meta = with stdenv.lib; {
+    description = "Zeromq-based message passing for Loki projects";
+    homepage = "https://github.com/loki-project/loki-mq";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ chiiruno ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ae76b9242d3..120a85f27b0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22198,6 +22198,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
 
   lime = callPackage ../development/libraries/lime { };
 
+  loki-mq = callPackage ../development/libraries/loki-mq { };
+
   luakit = callPackage ../applications/networking/browsers/luakit {
     inherit (luajitPackages) luafilesystem;
   };
