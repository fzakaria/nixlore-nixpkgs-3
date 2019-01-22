From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop: cleanup patchShebangs
Date: Tue, 22 Jan 2019 06:59:09 +0000
Message-ID: <54455.patch.779091f6b72d@nixpkgs.nixlore.dev>
In-Reply-To: <54455@nixpkgs.nixlore.dev>
References: <54455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54455/commits/779091f6b72dedcfdf2b7dca752829735e0b91c5
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was patched out already at https://github.com/hishamhm/htop/commit/1eda099d06837651a0e6fac4585e80f83363d4ef
---
 pkgs/tools/system/htop/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 68c6ef3c3ef5..8acdd7445745 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -15,10 +15,6 @@ stdenv.mkDerivation rec {
     [ ncurses ] ++
     lib.optionals stdenv.isDarwin [ IOKit ];
 
-  prePatch = ''
-    patchShebangs scripts/MakeHeader.py
-  '';
-
   meta = with stdenv.lib; {
     description = "An interactive process viewer for Linux";
     homepage = https://hisham.hm/htop/;
