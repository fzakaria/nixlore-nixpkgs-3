From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] goPackages.tagflag: init at b4e0d6bdcd327e72ac967a672213c45c36fa9735
Date: Thu, 02 Jun 2016 00:11:59 +0000
Message-ID: <15914.patch.ee3596f21228@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/ee3596f21228496655dada99da3b45795b9aabf9
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 32f92c859ab2..0e99563a9c2f 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2307,6 +2307,14 @@ let
     sha256 = "0f1jyd80grpr88gwhljx2x0xgsyzw07807n4z4axxxlybh5f0nh1";
   };
 
+  tagflag = buildFromGitHub rec {
+    rev    = "b4e0d6bdcd327e72ac967a672213c45c36fa9735";
+    owner  = "anacrolix";
+    repo   = "tagflag";
+    sha256 = "1cmbmza3b35ds4k3zk86q66vd2jj4b704f4r27x280wf5q3fwkrd";
+    propagatedBuildInputs = [ iter go-humanize xstrings missinggo-nofilesystem ];
+  };
+
   roaring = buildFromGitHub rec {
     rev    = "db18267a1ca5d1d4c9a91c23d585b1ce8e255e45";
     owner  = "RoaringBitmap";
