From: "Tyler Compton" <xaviosx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Remove Darwin as a supported platform
Date: Thu, 22 Feb 2018 04:09:46 +0000
Message-ID: <35311.patch.d5cdd329f180@nixpkgs.nixlore.dev>
In-Reply-To: <35311@nixpkgs.nixlore.dev>
References: <35311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35311/commits/d5cdd329f180d0319492357af4149ff5ffaf7cda
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.10.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.10.nix b/pkgs/development/compilers/go/1.10.nix
index c8b3349da96f..9d98d0ebca63 100644
--- a/pkgs/development/compilers/go/1.10.nix
+++ b/pkgs/development/compilers/go/1.10.nix
@@ -182,6 +182,6 @@ stdenv.mkDerivation rec {
     description = "The Go Programming language";
     license = licenses.bsd3;
     maintainers = with maintainers; [ cstrahan orivej wkennington velovix ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux;
   };
 }
