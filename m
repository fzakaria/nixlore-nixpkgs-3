From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: fix boost version to 1.65
Date: Sun, 07 Jan 2018 06:19:59 +0000
Message-ID: <33555.patch.c36ab6822753@nixpkgs.nixlore.dev>
In-Reply-To: <33555@nixpkgs.nixlore.dev>
References: <33555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33555/commits/c36ab6822753bb18b61a9c3f1676f56b90e06b66
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3008f2975eaf..4ef417a01704 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7879,7 +7879,7 @@ with pkgs;
 
   tweak = callPackage ../applications/editors/tweak { };
 
-  uhd = callPackage ../development/tools/misc/uhd { };
+  uhd = callPackage ../development/tools/misc/uhd { boost=boost165; };
 
   uisp = callPackage ../development/tools/misc/uisp { };
 
