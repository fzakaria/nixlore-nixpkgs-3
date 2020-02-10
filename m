From: "Thomaz Leite" <thomaz@actor.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hobbes: mark as broken on Darwin
Date: Mon, 10 Feb 2020 11:41:15 +0000
Message-ID: <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
In-Reply-To: <79699@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699/commits/2ac8f8faebc2be1aa4e01deb9268f5079635245b
X-GitHub-Login: thmzlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hobbes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
index b480d673a691..b56afc0a4351 100644
--- a/pkgs/development/tools/hobbes/default.nix
+++ b/pkgs/development/tools/hobbes/default.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation {
     license = licenses.asl20;
     maintainers = [ maintainers.thmzlt ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    broken = stdenv.isDarwin;
   };
 }
