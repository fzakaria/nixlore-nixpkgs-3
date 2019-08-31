From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.grpcio-tools: fix undefined symbol error on armv6l
Date: Sat, 31 Aug 2019 04:05:40 +0000
Message-ID: <67808.patch.71d3874967bb@nixpkgs.nixlore.dev>
In-Reply-To: <67808@nixpkgs.nixlore.dev>
References: <67808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67808/commits/71d3874967bbb91641e1f7dbdf88a7fec7f136fd
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-tools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index cb6e47a60026..95a076587a3d 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -9,6 +9,9 @@ buildPythonPackage rec {
     sha256 = "cbc35031ec2b29af36947d085a7fbbcd8b79b84d563adf6156103d82565f78db";
   };
 
+  # armv6l needs library to implement C++ atomics
+  GRPC_PYTHON_LDFLAGS = stdenv.lib.optional (stdenv.hostPlatform.system == "armv6l-linux") "-latomic";
+
   enableParallelBuilding = true;
 
   propagatedBuildInputs = [ protobuf grpcio ];
