From: "Tyson Whitehead" <twhitehead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] TheanoWithCuda: cudnn shouldn't be optional or list wrapped #26263
Date: Tue, 30 May 2017 22:17:02 +0000
Message-ID: <26263.patch.20730dc2805b@nixpkgs.nixlore.dev>
In-Reply-To: <26263@nixpkgs.nixlore.dev>
References: <26263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26263/commits/20730dc2805bdc030938518b90050f033ec580cd
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python27.withPackages drops nested propagatedBuildInputs
* not clear why cudnn was optional to begin with
---
 .../python-modules/Theano/theano-with-cuda/default.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix b/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
index c9ea79bef9a8..f65733557cb3 100644
--- a/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
+++ b/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
@@ -56,7 +56,8 @@ buildPythonPackage rec {
     pycuda
     cudatoolkit
     libgpuarray
-  ] ++ (stdenv.lib.optional (cudnn != null) [ cudnn ]);
+    cudnn
+  ];
 
   passthru.cudaSupport = true;
 }
