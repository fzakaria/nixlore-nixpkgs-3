From: "Eli Flanagan" <eflanagan@innovu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timewarrior: enable for darwin
Date: Tue, 13 Mar 2018 16:32:30 +0000
Message-ID: <36913.patch.e0bf8113bf05@nixpkgs.nixlore.dev>
In-Reply-To: <36913@nixpkgs.nixlore.dev>
References: <36913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36913/commits/e0bf8113bf05f66077db96ae6d31609dd12e8f1a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/timewarrior/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/timewarrior/default.nix b/pkgs/applications/misc/timewarrior/default.nix
index b2dcd418fb26..42f3d1646c57 100644
--- a/pkgs/applications/misc/timewarrior/default.nix
+++ b/pkgs/applications/misc/timewarrior/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     homepage = https://tasktools.org/projects/timewarrior.html;
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer mrVanDalo ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
 
