From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/68] rPackages.tera: fix build
Date: Sat, 05 Dec 2026 20:29:06 +0000
Message-ID: <598093.patch.b6551b899a02@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/b6551b899a02eb09b5e7d1387f7b51663173b7ec
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202906.ExTYIp3joMWWoouXddKRGFEpcW9JYOZT5vJwGEr27i4@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3d4dffddea6d..5cf2288b211b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1127,6 +1127,10 @@ let
       rustc
     ];
     telegramR = [ pkgs.pkg-config ];
+    tera = with pkgs; [
+      cargo
+      rustc
+    ];
     tergo = with pkgs; [
       cargo
       rustc
