From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortune: fix Darwin build
Date: Thu, 29 Jan 2015 18:15:50 +0000
Message-ID: <6061.patch.bc6a35c92d88@nixpkgs.nixlore.dev>
In-Reply-To: <6061@nixpkgs.nixlore.dev>
References: <6061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6061/commits/bc6a35c92d8865bd10141ea8fc08346343e6e60e
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fortune/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 68f826a9d93b..941aa7564204 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation {
   preConfigure = ''
     sed -i "s|/usr/|$out/|" Makefile 
   '';
+
+  preBuild = ''
+    makeFlagsArray=("CC=$CC" "REGEXDEFS=-DHAVE_REGEX_H -DPOSIX_REGEX" "LDFLAGS=")
+  '';
   
   postInstall = ''
     ln -s $out/games/fortune $out/bin/fortune
