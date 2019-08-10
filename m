From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic: Don't disable static on curl for git
Date: Sat, 10 Aug 2019 04:41:10 +0000
Message-ID: <66416.patch.5dc8f21869af@nixpkgs.nixlore.dev>
In-Reply-To: <66416@nixpkgs.nixlore.dev>
References: <66416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66416/commits/5dc8f21869aff0ceaf1e4958da5cd75c4b99fd9e
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 108c6006fb64..fb011f78406a 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -69,6 +69,7 @@ in {
       haskellStaticAdapter;
   };
 
+  curl = super.curl.overrideAttrs (old: { dontDisableStatic = true; });
   ncurses = super.ncurses.override {
     enableStatic = true;
   };
