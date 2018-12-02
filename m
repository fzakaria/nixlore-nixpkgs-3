From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pygmo: remove uneeded variables and make pretty
Date: Sun, 02 Dec 2018 16:57:53 +0000
Message-ID: <51399.patch.4e3a564f6f5e@nixpkgs.nixlore.dev>
In-Reply-To: <51399@nixpkgs.nixlore.dev>
References: <51399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51399/commits/4e3a564f6f5ed9dda4f5817d6f4f7dd2d71f3df4
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygmo/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygmo/default.nix b/pkgs/development/python-modules/pygmo/default.nix
index 969006469a6f..af9ec1e4de1b 100644
--- a/pkgs/development/python-modules/pygmo/default.nix
+++ b/pkgs/development/python-modules/pygmo/default.nix
@@ -23,7 +23,11 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ numpy cloudpickle ipyparallel numba ];
 
   preBuild = ''
-    cmake -DCMAKE_INSTALL_PREFIX=$out -DPAGMO_BUILD_TESTS=no -DCMAKE_SYSTEM_NAME=Linux -DPagmo_DIR=${pagmo2} -DPAGMO_BUILD_PYGMO=yes -DPAGMO_BUILD_PAGMO=no -DPAGMO_WITH_EIGEN3=yes -DPAGMO_WITH_NLOPT=yes -DNLOPT_LIBRARY=${nlopt}/lib/libnlopt.so -DPAGMO_WITH_IPOPT=yes
+    cmake -DCMAKE_INSTALL_PREFIX=$out \
+      -DPagmo_DIR=${pagmo2} \
+      -DPAGMO_BUILD_PYGMO=yes \
+      -DPAGMO_BUILD_PAGMO=no \
+      -DNLOPT_LIBRARY=${nlopt}/lib/libnlopt.so
 
     make install
     mv $out/lib/python*/site-packages/pygmo wheel
