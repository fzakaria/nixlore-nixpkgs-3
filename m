From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python memory_profiler: 0.27 -> 0.39
Date: Thu, 19 Nov 2015 12:55:10 +0000
Message-ID: <11148.patch.7bcd12f87ea5@nixpkgs.nixlore.dev>
In-Reply-To: <11148@nixpkgs.nixlore.dev>
References: <11148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11148/commits/7bcd12f87ea5e6ff80367a20c230e1ef1c52949c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c9a6698f1d..32de04afcbc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8863,19 +8863,18 @@ let
 
 
   memory_profiler = buildPythonPackage rec {
-    name = "memory_profiler-0.27";
+    name = "memory_profiler-${version}";
+    version = "0.39";
 
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/m/memory_profiler/memory_profiler-0.27.tar.gz";
-      md5 = "212c0d7452dbaffb6b09474ac07b0668";
+      url = "https://pypi.python.org/packages/source/m/memory_profiler/${name}.tar.gz";
+      sha256 = "61021f2dade7edd6cc09d7924bfdccc453bd1949608412a3e021d44a410d3a23";
     };
 
-    # error: invalid command 'test'
-    doCheck = false;
-
     meta = {
       description = "A module for monitoring memory usage of a python program";
       homepage = http://pypi.python.org/pypi/memory_profiler;
+      license = licenses.bsd;
     };
   };
 
