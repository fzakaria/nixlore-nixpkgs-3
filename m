From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add myself to the maintainers list
Date: Mon, 15 Sep 2014 19:22:06 +0000
Message-ID: <4100.patch.341616a8b9ef@nixpkgs.nixlore.dev>
In-Reply-To: <4100@nixpkgs.nixlore.dev>
References: <4100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4100/commits/341616a8b9ef9943751d64ead3071a8085e24889
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                            | 1 +
 .../git-and-tools/git-remote-gcrypt/default.nix                | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a6c41bbe17f1..bacfe916d6ca 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -46,6 +46,7 @@
   ederoyd46 = "Matthew Brown <matt@ederoyd.co.uk>";
   edwtjo = "Edward Tjörnhammar <ed@cflags.cc>";
   eelco = "Eelco Dolstra <eelco.dolstra@logicblox.com>";
+  ellis = "Ellis Whitehead <nixos@ellisw.net>";
   emery = "Emery Hemingway <emery@vfemail.net>";
   ertes = "Ertugrul Söylemez <ertesx@gmx.de>";
   falsifian = "James Cook <james.cook@utoronto.ca>";
diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-gcrypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-gcrypt/default.nix
index f2765e046969..0f4e143324cd 100644
--- a/pkgs/applications/version-management/git-and-tools/git-remote-gcrypt/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-remote-gcrypt/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/joeyh/git-remote-gcrypt";
     description = "GNU Privacy Guard-encrypted git remote";
-    license = self.stdenv.lib.licenses.gpl3;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ ellis ];
   };
 }
