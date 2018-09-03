From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: Mark as broken on aarch64
Date: Mon, 03 Sep 2018 18:51:14 +0000
Message-ID: <46002.patch.c34b72ae010a@nixpkgs.nixlore.dev>
In-Reply-To: <46002@nixpkgs.nixlore.dev>
References: <46002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46002/commits/c34b72ae010aa064b9fa97c6c073a656384d4e33
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitea/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index c6eb563155f6..82f416af47e4 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -46,5 +46,6 @@ buildGoPackage rec {
     homepage = https://gitea.io;
     license = licenses.mit;
     maintainers = [ maintainers.disassembler ];
+    broken = stdenv.isAarch64;
   };
 }
