From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.tifffile: 2018.10.18 -> 0.15.1
Date: Fri, 30 Nov 2018 13:29:27 +0000
Message-ID: <51279.patch.bb43488ce6a9@nixpkgs.nixlore.dev>
In-Reply-To: <51279@nixpkgs.nixlore.dev>
References: <51279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51279/commits/bb43488ce6a9531e9c8e39255fb41a7c9dfd759e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrade package. 2018.XX.XX are not official releases? Fixes
dask-image build as well.
---
 pkgs/development/python-modules/tifffile/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
index 5ac2b0389416..0e888d4ac272 100644
--- a/pkgs/development/python-modules/tifffile/default.nix
+++ b/pkgs/development/python-modules/tifffile/default.nix
@@ -3,11 +3,14 @@
 
 buildPythonPackage rec {
   pname = "tifffile";
-  version = "2018.10.18";
+  # 2018.10.18 and 2018.11.6 are not releases...?
+  # https://github.com/blink1073/tifffile/issues/54
+  # anaconda uses 0.15.1
+  version = "0.15.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9ca8ee9a54d10d2b38ec262cc65abb687f38c34aa9cda23bb22077cd48a9b1ff";
+    sha256 = "1fbb2cfd57fd8e42e417bc29001a17f319701f1be00e0b8a0004a52da93f1b08";
   };
 
   checkInputs = [ nose ];
