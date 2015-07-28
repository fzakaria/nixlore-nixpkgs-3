From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adom: get rid of unneeded process
Date: Tue, 28 Jul 2015 10:01:12 +0000
Message-ID: <9026.patch.269c52e896c9@nixpkgs.nixlore.dev>
In-Reply-To: <9026@nixpkgs.nixlore.dev>
References: <9026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9026/commits/269c52e896c9f2f3efc9fea38a57874f55f99dea
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/adom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index 4c62ac4ee34a..74fe5232fa11 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     mkdir $out/bin
     cat >$out/bin/adom <<EOF
     #! ${stdenv.shell}
-    (cd $out; $out/adom ; )
+    (cd $out; exec $out/adom ; )
     EOF
     chmod +x $out/bin/adom
   '';
