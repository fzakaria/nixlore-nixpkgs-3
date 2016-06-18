From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.evdev: 0.4.7 -> 0.6.1
Date: Sat, 18 Jun 2016 17:06:13 +0000
Message-ID: <16313.patch.114574de54bb@nixpkgs.nixlore.dev>
In-Reply-To: <16313@nixpkgs.nixlore.dev>
References: <16313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16313/commits/114574de54bb0f2c6b5a8ddcbdbff0d213a90717
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 014a28791006..5286ee52a268 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5786,18 +5786,17 @@ in modules // {
 
 
   evdev = buildPythonPackage rec {
-    version = "0.4.7";
+    version = "0.6.1";
     name = "evdev-${version}";
-    disabled = isPy34;  # see http://bugs.python.org/issue21121
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/e/evdev/${name}.tar.gz";
-      sha256 = "1mz8cfncpxc1wbk2nj7apl0ssqc0vfndysxchq3wabd9vzx5p71k";
+      sha256 = "0fwaffw1ga7vqa28zy8kc1pycn9xddzw2knd6hd1kkp5c4acgcv7";
     };
 
     buildInputs = with self; [ pkgs.linuxHeaders ];
 
-    patchPhase = "sed -e 's#/usr/include/linux/input.h#${pkgs.linuxHeaders}/include/linux/input.h#' -i setup.py";
+    setupPyBuildFlags = ["--evdev-headers ${pkgs.linuxHeaders}/include/linux/input.h:${pkgs.linuxHeaders}/include/linux/input-event-codes.h"];
 
     doCheck = false;
 
