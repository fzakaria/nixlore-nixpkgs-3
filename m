From: "Winnie Quinn" <me@winniequinn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspcud: add darwin platform support
Date: Tue, 12 Sep 2017 16:51:44 +0000
Message-ID: <29280.patch.3dd56dc4289c@nixpkgs.nixlore.dev>
In-Reply-To: <29280@nixpkgs.nixlore.dev>
References: <29280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29280/commits/3dd56dc4289c9f296c7bae72c803b9cad55c4830
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works because `gringo` now builds on Darwin.
---
 pkgs/tools/misc/aspcud/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/aspcud/default.nix b/pkgs/tools/misc/aspcud/default.nix
index f3d2cbca6516..974b7691cb93 100644
--- a/pkgs/tools/misc/aspcud/default.nix
+++ b/pkgs/tools/misc/aspcud/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Solver for package problems in CUDF format using ASP";
     homepage = http://potasssco.sourceforge.net/;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = [ maintainers.hakuch ];
     license = licenses.gpl3Plus;
   };
