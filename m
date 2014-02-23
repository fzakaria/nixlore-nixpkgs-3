From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvirt-python: Update 1.2.0 -> 1.2.1
Date: Sun, 23 Feb 2014 08:34:37 +0000
Message-ID: <1818.patch.3b872d56e277@nixpkgs.nixlore.dev>
In-Reply-To: <1818@nixpkgs.nixlore.dev>
References: <1818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1818/commits/3b872d56e277e37e1e24cf1c3d36a137a9591cda
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d2b8efd446d..c07f32541056 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8527,11 +8527,11 @@ pythonPackages = modules // import ./python-packages-generated.nix {
 
   libvirt = pkgs.stdenv.mkDerivation rec {
     name = "libvirt-python-${version}";
-    version = "1.2.0";
+    version = "1.2.1";
 
     src = fetchurl {
       url = "http://libvirt.org/sources/python/${name}.tar.gz";
-      sha256 = "0azml1yv9iqnpj4sdg1wwsa70q7kb06lv85p63qwyd8vrd0y7rrg";
+      sha256 = "0ip2h2nklynvcz4kahlvqlhh6k6xhmym7mkvxqbhfz8mddh5irdw";
     };
 
     buildInputs = [ python pkgs.pkgconfig pkgs.libvirt lxml ];
@@ -8543,7 +8543,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
     meta = {
       homepage = http://www.libvirt.org/;
       description = "libvirt Python bindings";
-      license = "LGPLv2";
+      license = pkgs.lib.license.lgpl2;
     };
   };
 
