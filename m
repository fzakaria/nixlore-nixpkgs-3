From: "Robert Vollmert" <rob@vllmrt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-modules/protobuf: fix darwin build by using $CXX instead of $CC
Date: Thu, 15 Jun 2017 17:42:09 +0000
Message-ID: <26606.patch.5bb710a5ac98@nixpkgs.nixlore.dev>
In-Reply-To: <26606@nixpkgs.nixlore.dev>
References: <26606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26606/commits/5bb710a5ac988574a62de8b76f89eb4039444a79
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #26531 (or works around the issue), which is that python's
build_ext target builds the C++ sources using $CC, which doesn't
provide the C++ system headers with nix.
---
 pkgs/development/python-modules/protobuf.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/protobuf.nix b/pkgs/development/python-modules/protobuf.nix
index f2f0f5025d11..1881424432eb 100644
--- a/pkgs/development/python-modules/protobuf.nix
+++ b/pkgs/development/python-modules/protobuf.nix
@@ -23,7 +23,9 @@ buildPythonPackage rec {
     export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION_VERSION=2
   '';
 
+  # force use of $CXX to ensure C++ system headers are available
   preBuild = optionalString (versionAtLeast protobuf.version "2.6.0") ''
+    export CC=$CXX
     ${python}/bin/${python.executable} setup.py build_ext --cpp_implementation
   '';
 
