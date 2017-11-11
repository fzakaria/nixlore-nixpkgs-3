From: "Guillaume Buisson" <guillaume.buisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: use mono50
Date: Sat, 11 Nov 2017 14:47:57 +0000
Message-ID: <31524.patch.bc8b645d8555@nixpkgs.nixlore.dev>
In-Reply-To: <31524@nixpkgs.nixlore.dev>
References: <31524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31524/commits/bc8b645d855554a7c1f99398d621cc5e5fec102b
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jackett is crashing using mono 4.x+, switch to mono50
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160936af5ae9..d5e20a31d152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2777,7 +2777,9 @@ with pkgs;
 
   jaaa = callPackage ../applications/audio/jaaa { };
 
-  jackett = callPackage ../servers/jackett { };
+  jackett = callPackage ../servers/jackett {
+    mono = mono50;
+  };
 
   jade = callPackage ../tools/text/sgml/jade { };
 
