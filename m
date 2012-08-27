From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Add quotes to wrapProgram's arguments
Date: Mon, 27 Aug 2012 09:01:27 +0000
Message-ID: <117.patch.a23f6dc4c47d@nixpkgs.nixlore.dev>
In-Reply-To: <117@nixpkgs.nixlore.dev>
References: <117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117/commits/a23f6dc4c47d1427f307b1d7459c724b2d675eec
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plowshare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/plowshare/default.nix b/pkgs/tools/misc/plowshare/default.nix
index 83f7c62c4267..e3463c6a1d40 100644
--- a/pkgs/tools/misc/plowshare/default.nix
+++ b/pkgs/tools/misc/plowshare/default.nix
@@ -21,7 +21,7 @@ in stdenv.mkDerivation {
     make PREFIX="$out" install
 
     for fn in plow{del,down,list,up}; do
-      wrapProgram "$out/bin/$fn" --prefix PATH : ${curl}/bin
+      wrapProgram "$out/bin/$fn" --prefix PATH : "${curl}/bin"
     done
   '';
 
