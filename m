From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] ceph: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:41 +0000
Message-ID: <600851.patch.b1dee35b259c@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/b1dee35b259cf149c9b566c26ab00927853ad044
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152341.6OU0j8sMfevzZKZxblq21c963JghjwyllmRUOg8s8NI@z>

---
 pkgs/by-name/ce/ceph/ceph.nix  | 2 ++
 pkgs/by-name/ce/ceph/scope.nix | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index c39c3db73072..a6ee42ac98a5 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -26,6 +26,7 @@
   arrow-cpp,
   babeltrace,
   ceph-boost,
+  ceph-boost-python,
   bzip2,
   cryptsetup,
   cunit,
@@ -178,6 +179,7 @@ stdenv.mkDerivation {
       arrow-cpp
       babeltrace
       ceph-boost
+      ceph-boost-python
       bzip2
       # Adding `ceph-python-env` here adds the env's `site-packages` to `PYTHONPATH` during the build.
       # This is important, otherwise the build system may not find the Python deps and then
diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
index 563e9a2733a7..0b6c59910953 100644
--- a/pkgs/by-name/ce/ceph/scope.nix
+++ b/pkgs/by-name/ce/ceph/scope.nix
@@ -14,7 +14,8 @@ lib.makeScope pkgs.newScope (self: {
   #   and default to that.
   # * The version that Ceph downloads if `-DWITH_SYSTEM_BOOST:BOOL=ON` is not given
   #   is declared in `cmake/modules/BuildBoost.cmake` line `set(boost_version ...)`.
-  ceph-boost = self.callPackage (
+  ceph-boost = self.callPackage ({ boost187 }: boost187) { };
+  ceph-boost-python = self.callPackage (
     { boost187, ceph-python }:
     boost187.override {
       enablePython = true;
