From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.neovim: disable tests, enable Python 3.5
Date: Sat, 28 May 2016 14:02:11 +0000
Message-ID: <15781.patch.d7226e5d0c3a@nixpkgs.nixlore.dev>
In-Reply-To: <15781@nixpkgs.nixlore.dev>
References: <15781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15781/commits/d7226e5d0c3a4b668986a06b547e55dcabc8e780
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests weren't actually run except for with 3.5, where they failed.
This lead to the assumption neovim was broken on 3.5 while it was not,
because the test suite was simply invoked incorrectly.

This package needs nose as test runner, however, it also depends on
pkgs.neovim but because of a circular dependency we cannot add it, and
therefore have to properly disable tests.
---
 pkgs/top-level/python-packages.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46e01e6f5655..deb9ad012f0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26350,13 +26350,21 @@ in modules // {
     version = "0.1.8";
     name = "neovim-${version}";
 
-    disabled = isPy35;
-
     src = pkgs.fetchurl {
       url = "mirror://pypi/n/neovim/${name}.tar.gz";
       sha256 = "06g84f0l208jrc1iqa4vk9kgwr77z1ya8cq39cygpq88yjj28whi";
     };
 
+    buildInputs = with self; [ nose ];
+
+    checkPhase = ''
+      nosetests
+    '';
+
+    # Tests require pkgs.neovim,
+    # which we cannot add because of circular dependency.
+    doCheck = false;
+
     propagatedBuildInputs = with self; [ msgpack ]
       ++ optional (!isPyPy) greenlet
       ++ optional (!isPy34) trollius;
