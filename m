From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sawfish: 1.12.0 -> 1.12.90
Date: Wed, 28 Feb 2018 03:48:47 +0000
Message-ID: <36011.patch.69741af77e96@nixpkgs.nixlore.dev>
In-Reply-To: <36011@nixpkgs.nixlore.dev>
References: <36011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36011/commits/69741af77e9660ab8e2d1473cb51fd8c9b7522bb
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/sawfish --help` got 0 exit code
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/sawfish --version` and found version 1.12.90
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/sawfish --help` and found version 1.12.90
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/.sawfish-wrapped --help` got 0 exit code
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/.sawfish-wrapped --version` and found version 1.12.90
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/.sawfish-wrapped --help` and found version 1.12.90
- found 1.12.90 with grep in /nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90

cc "@AndersonTorres"
---
 pkgs/applications/window-managers/sawfish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/sawfish/default.nix b/pkgs/applications/window-managers/sawfish/default.nix
index d18ffb507956..c219c81c2a50 100644
--- a/pkgs/applications/window-managers/sawfish/default.nix
+++ b/pkgs/applications/window-managers/sawfish/default.nix
@@ -11,12 +11,12 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
 
   name = "sawfish-${version}";
-  version = "1.12.0";
+  version = "1.12.90";
   sourceName = "sawfish_${version}";
 
   src = fetchurl {
     url = "http://download.tuxfamily.org/sawfish/${sourceName}.tar.xz";
-    sha256 = "1z7awzgw8d15aw17kpbj460pcxq8l2rhkaxk47w7yg9qrmg0xja4";
+    sha256 = "18p8srqqj9vjffg13qhspfz2gr1h4vfs10qzlv89g76r289iam31";
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
