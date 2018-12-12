From: "Casey Ransom" <casey@dailykos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdsh: enable macOS
Date: Wed, 12 Dec 2018 16:45:09 +0000
Message-ID: <51915.patch.445863b77753@nixpkgs.nixlore.dev>
In-Reply-To: <51915@nixpkgs.nixlore.dev>
References: <51915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51915/commits/445863b77753d70768f2e4d741bb6f0a9d604104
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pdsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
index 812d335e8087..f5c74cfb511f 100644
--- a/pkgs/tools/networking/pdsh/default.nix
+++ b/pkgs/tools/networking/pdsh/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
       while timeouts occur on some connections.
     '';
 
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.peti ];
   };
 }
