From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crispy-doom: Enabled darwin hydra building
Date: Mon, 06 Aug 2018 06:30:12 +0000
Message-ID: <44536.patch.e00be49b7f67@nixpkgs.nixlore.dev>
In-Reply-To: <44536@nixpkgs.nixlore.dev>
References: <44536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44536/commits/e00be49b7f67aa4d5b2857ee3445111dadaf439f
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/crispy-doom/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/crispy-doom/default.nix b/pkgs/games/crispy-doom/default.nix
index 53a4fcaaaba1..3c4744ebe1ad 100644
--- a/pkgs/games/crispy-doom/default.nix
+++ b/pkgs/games/crispy-doom/default.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
     longDescription = "Crispy Doom is a limit-removing enhanced-resolution Doom source port based on Chocolate Doom. Its name means that 640x400 looks \"crisp\" and is also a slight reference to its origin.";
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.unix;
-    hydraPlatforms = stdenv.lib.platforms.linux; # darwin times out
     maintainers = with stdenv.lib.maintainers; [ neonfuz ];
   };
 }
