From: =?utf-8?q?Roman_Pla=CC=81s=CC=8Cil?= <me@rplasil.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vifm: works on macos too
Date: Thu, 28 Feb 2019 05:39:13 +0000
Message-ID: <56506.patch.9513a7b8e09c@nixpkgs.nixlore.dev>
In-Reply-To: <56506@nixpkgs.nixlore.dev>
References: <56506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56506/commits/9513a7b8e09c0939c79a1905053c94819c8bd2b9
X-GitHub-Login: Quiark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vifm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
index c568a056514f..b61864e026a6 100644
--- a/pkgs/applications/misc/vifm/default.nix
+++ b/pkgs/applications/misc/vifm/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "A vi-like file manager";
     maintainers = with maintainers; [ raskin garbas ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.gpl2;
     downloadPage = "https://vifm.info/downloads.shtml";
     homepage = https://vifm.info/;
