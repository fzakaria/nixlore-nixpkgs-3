From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lp_solve: mark as broken
Date: Sat, 19 Mar 2016 00:46:09 +0000
Message-ID: <14037.patch.649c2cd027f5@nixpkgs.nixlore.dev>
In-Reply-To: <14037@nixpkgs.nixlore.dev>
References: <14037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14037/commits/649c2cd027f5c9be5102839cb9b4988e0b28e33b
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://hydra.nixos.org/build/32393768/log/raw
---
 pkgs/applications/science/math/lp_solve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
index 7726793fcaf8..b92691cb6119 100644
--- a/pkgs/applications/science/math/lp_solve/default.nix
+++ b/pkgs/applications/science/math/lp_solve/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
     license     = licenses.gpl2Plus;
     maintainers = with maintainers; [ smironov ];
     platforms   = platforms.unix;
+    broken      = true;
   };
 
 }
