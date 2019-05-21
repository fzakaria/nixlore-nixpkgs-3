From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <vlaci@balabit.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multipath-tools: fix download URL
Date: Tue, 21 May 2019 18:29:05 +0000
Message-ID: <61824.patch.3c66a05a7bfc@nixpkgs.nixlore.dev>
In-Reply-To: <61824@nixpkgs.nixlore.dev>
References: <61824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61824/commits/3c66a05a7bfcc3530b04c422b8747fec7f1e6e55
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL was mistakenly truncated in the following commit:
    57bccb3cb8f treewide: http -> https sources (#42676)
---
 pkgs/os-specific/linux/multipath-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
index 6488f98565a9..2ec74a222438 100644
--- a/pkgs/os-specific/linux/multipath-tools/default.nix
+++ b/pkgs/os-specific/linux/multipath-tools/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     name = "${name}.tar.gz";
-    url = "https://git.opensvc.com/";
+    url = "https://git.opensvc.com/?p=multipath-tools/.git;a=snapshot;h=e165b73a16fc9027aa3306df40052038c175be1b;sf=tgz";
     sha256 = "159hxvbk9kh1qay9x04w0gsqzg0hkl5yghfc1wi9kv2n5pcwbkpm";
   };
 
