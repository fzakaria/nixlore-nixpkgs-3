From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: 2.3.1 -> 2.3.3 (CVE-2016-2074)
Date: Thu, 26 May 2016 16:17:14 +0000
Message-ID: <15724.patch.b4e83a82f631@nixpkgs.nixlore.dev>
In-Reply-To: <15724@nixpkgs.nixlore.dev>
References: <15724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15724/commits/b4e83a82f6316cfd695f73d32be91dc5b35994cf
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openvswitch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index 0e5dbeebf921..60869eacd9dd 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -6,12 +6,12 @@ with stdenv.lib;
 let
   _kernel = kernel;
 in stdenv.mkDerivation rec {
-  version = "2.3.1";
+  version = "2.3.3";
   name = "openvswitch-${version}";
 
   src = fetchurl {
     url = "http://openvswitch.org/releases/${name}.tar.gz";
-    sha256 = "1lmwyhm5wmdv1l4v1v5xd36d5ra21jz9ix57nh1lgm8iqc0lj5r1";
+    sha256 = "0wc4rjw4jalbvmfbw08d2vhpvjy6wa4k7jm6ilcndsnyxr7zq6m6";
   };
 
   kernel = optional (_kernel != null) _kernel.dev;
