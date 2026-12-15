From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ly: platforms.unix -> platforms.linux ++ platforms.bsd
Date: Tue, 15 Dec 2026 14:38:48 +0000
Message-ID: <602794.patch.23ed85447f6c@nixpkgs.nixlore.dev>
In-Reply-To: <602794@nixpkgs.nixlore.dev>
References: <602794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602794/commits/23ed85447f6ca130661dc829a22a1d84a138609f
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215143848.OKeSBwVSJBtErAVVEuM8qJKrWd39qut5hfVAsgpMo2Q@z>

---
 pkgs/by-name/ly/ly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 2545f38488e9..c5f4412215a7 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zacharyarnaise
     ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux ++ lib.platforms.bsd;
   };
 })
