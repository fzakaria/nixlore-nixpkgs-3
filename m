From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] rounded-mgenplus: replace p7zip with libarchive
Date: Thu, 14 May 2020 18:56:10 +0000
Message-ID: <87837.patch.50e3db895038@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/50e3db895038822c2d66cf73c0c0dfba16ff5d30
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/rounded-mgenplus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/rounded-mgenplus/default.nix b/pkgs/data/fonts/rounded-mgenplus/default.nix
index eccbddd1851d..2795d406d47a 100644
--- a/pkgs/data/fonts/rounded-mgenplus/default.nix
+++ b/pkgs/data/fonts/rounded-mgenplus/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchzip, p7zip }:
+{ lib, fetchzip, libarchive }:
 
 let
   pname = "rounded-mgenplus";
@@ -8,7 +8,7 @@ in fetchzip rec {
 
   url = "https://osdn.jp/downloads/users/8/8598/${name}.7z";
   postFetch = ''
-    ${p7zip}/bin/7z x $downloadedFile
+    ${libarchive}/bin/bsdtar -xf $downloadedFile
     install -m 444 -D -t $out/share/fonts/${pname} ${pname}-*.ttf
   '';
   sha256 = "0vwdknagdrl5dqwpb1x5lxkbfgvbx8dpg7cb6yamgz71831l05v1";
