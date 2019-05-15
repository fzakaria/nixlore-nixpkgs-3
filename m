From: "Svein Ove Aas" <svein@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/games/adom/default.nix
Date: Wed, 15 May 2019 14:55:35 +0000
Message-ID: <61543.patch.5eaa1e2b4b22@nixpkgs.nixlore.dev>
In-Reply-To: <61543@nixpkgs.nixlore.dev>
References: <61543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61543/commits/5eaa1e2b4b22eb22822a3a75bbb30255f112d161
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/games/adom/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index f8cbf7d6cc47..2f0e5518ec49 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -49,6 +49,7 @@ let
     '';
 
     installPhase = ''
+      runHook preInstall
       mkdir -p $out/share/adom $out/bin
       cp -a * $out/share/adom
 
