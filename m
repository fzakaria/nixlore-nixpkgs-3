From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ripgrep: add meta.binPath
Date: Sat, 24 Aug 2019 14:40:21 +0000
Message-ID: <67392.patch.95c9d18e4661@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392/commits/95c9d18e466167439e44526030d761a935361319
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ripgrep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 963ef99c68a1..1556f58f14c3 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -38,5 +38,6 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ unlicense /* or */ mit ];
     maintainers = with maintainers; [ tailhook globin ma27 ];
     platforms = platforms.all;
+    binPath = "/bin/rg";
   };
 }
