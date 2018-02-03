From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <esz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doom-bcc-git: CC=cc (for Darwin)
Date: Sat, 03 Feb 2018 23:13:46 +0000
Message-ID: <34572.patch.a5f91d1f15be@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572/commits/a5f91d1f15be06c066b04ec08fa1ab60ad44e9c2
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zdoom/bcc-git.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/zdoom/bcc-git.nix b/pkgs/games/zdoom/bcc-git.nix
index ce531e854edf..2a1219e66ea0 100644
--- a/pkgs/games/zdoom/bcc-git.nix
+++ b/pkgs/games/zdoom/bcc-git.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation {
   };
 
   enableParallelBuilding = true;
+  makeFlags = ["CC=cc"];
 
   patches = [ ./bcc-warning-fix.patch ];
 
