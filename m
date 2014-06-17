From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-3.15: upgrade to 3.15.1
Date: Tue, 17 Jun 2014 06:27:40 +0000
Message-ID: <2991.patch.5bc69209b1a0@nixpkgs.nixlore.dev>
In-Reply-To: <2991@nixpkgs.nixlore.dev>
References: <2991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2991/commits/5bc69209b1a0d1e2b713d80b4c1a8ccfb95ade07
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-3.15.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-3.15.nix b/pkgs/os-specific/linux/kernel/linux-3.15.nix
index 69721292b5b0..531b85b789aa 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.15.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.15.nix
@@ -1,13 +1,12 @@
 { stdenv, fetchurl, ... } @ args:
 
 import ./generic.nix (args // rec {
-  version = "3.15";
+  version = "3.15.1";
   extraMeta.branch = "3.15";
-  modDirVersion = "3.15.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v3.x/linux-${version}.tar.xz";
-    sha256 = "153pn0zjzgi3ls4gy12n900ayskpq0yncn0vra5glh20ps3px4n3";
+    sha256 = "0bmzag945bb9v20xc2f6i4syx456prai3qj5cxhm8cb76wby4s8b";
   };
 
   features.iwlwifi = true;
