From: "Amelorate" <ameilorate2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nmfd: Fix build errors from adding manpage
Date: Thu, 27 Dec 2018 01:04:33 +0000
Message-ID: <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
In-Reply-To: <52948@nixpkgs.nixlore.dev>
References: <52948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52948/commits/c0217d79fbacf15a6963d1dc22df37e0a5463a89
X-GitHub-Login: Ameliorate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nmfd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/nmfd/default.nix b/pkgs/tools/misc/nmfd/default.nix
index c8433edf7753..f535c03776cc 100644
--- a/pkgs/tools/misc/nmfd/default.nix
+++ b/pkgs/tools/misc/nmfd/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     mkdir -p $out/bin
+    mkdir -p $out/share/man/man1
     '';
 
   meta = with stdenv.lib; {
