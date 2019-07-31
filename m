From: "gcv" <gepardcv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: Allow GnuPG1 to build on all platforms.
Date: Wed, 31 Jul 2019 00:51:01 +0000
Message-ID: <65617.patch.2a2fcbb274e3@nixpkgs.nixlore.dev>
In-Reply-To: <65617@nixpkgs.nixlore.dev>
References: <65617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65617/commits/2a2fcbb274e355aa053a94df2c15801b733e5c66
X-GitHub-Login: gcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/1.nix b/pkgs/tools/security/gnupg/1.nix
index b86bb1a221c6..3b916378bf52 100644
--- a/pkgs/tools/security/gnupg/1.nix
+++ b/pkgs/tools/security/gnupg/1.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
       other applications.  A wealth of frontend applications and libraries are
       available.
     '';
-    platforms = platforms.gnu ++ platforms.linux; # arbitrary choice
+    platforms = platforms.all;
   };
 }
