From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pyspotify: update to latest version
Date: Sat, 06 Jul 2013 09:15:41 +0000
Message-ID: <719.patch.1aad70826e8b@nixpkgs.nixlore.dev>
In-Reply-To: <719@nixpkgs.nixlore.dev>
References: <719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/719/commits/1aad70826e8b4736d8d8a3dc4a67696c2338bb94
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e56a26ec882..2a65c8e8ecfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6182,12 +6182,11 @@ pythonPackages = python.modules // rec {
   pyspotify = buildPythonPackage rec {
     name = "pyspotify-${version}";
   
-    version = "1.10";
+    version = "1.11";
   
-    src = fetchgit {
-      url = "https://github.com/mopidy/pyspotify.git";
-      rev = "refs/tags/v${version}";
-      sha256 = "1rvgrviwn6f037m8vq395chz6a1119dbsdhfwdbv5ambi0bak6ll";
+    src = fetchurl {
+      url = "https://github.com/mopidy/pyspotify/archive/v1.11.tar.gz";
+      sha256 = "089ml6pqr3f2d15n70jpzbaqjp5pjgqlyv4algkxw92xscjw2izg";
     };
   
     buildInputs = [ pkgs.libspotify ]
