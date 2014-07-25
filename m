From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rsync: sha256 for the patch was updated
Date: Fri, 25 Jul 2014 13:16:40 +0000
Message-ID: <3373.patch.073369cdaa0b@nixpkgs.nixlore.dev>
In-Reply-To: <3373@nixpkgs.nixlore.dev>
References: <3373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3373/commits/073369cdaa0bed835c15c645477ee8b1df4230cc
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rsync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 6a5c574f6383..00a00530df44 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   srcs = [mainSrc] ++ stdenv.lib.optional enableCopyDevicesPatch patchesSrc;
   patches = [(fetchurl {
       url = "https://git.samba.org/?p=rsync.git;a=commitdiff_plain;h=0dedfbce2c1b851684ba658861fe9d620636c56a";
-      sha256 = "1jpwwdf07naqxc8fv1lspc95jgk50j5j3wvf037bjay2qzpwjmvf";
+      sha256 = "0j1pqmwsqc5mh815x28izi4baki2y2r5q8k7ma1sgs4xsgjc4rk8";
       name = "CVE-2014-2855.patch";
     })]
     ++ stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff";
