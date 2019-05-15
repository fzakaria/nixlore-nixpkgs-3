From: "Svein Ove Aas" <svein@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/adom/default.nix
Date: Wed, 15 May 2019 14:55:36 +0000
Message-ID: <61543.patch.985c5b2dd810@nixpkgs.nixlore.dev>
In-Reply-To: <61543@nixpkgs.nixlore.dev>
References: <61543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61543/commits/985c5b2dd81012ff81dc92e19f04a4b5632ce61f
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/games/adom/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index 2f0e5518ec49..7f1ea56a07a2 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -65,6 +65,7 @@ let
       cd $out/share/adom; exec adom
       EOF
       chmod +x $out/bin/adom
+      runHook postInstall
     '';
 
     meta = with stdenv.lib; {
