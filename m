From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use the install command for installPhase
Date: Mon, 25 Mar 2019 01:09:47 +0000
Message-ID: <58233.patch.76d26834c7c1@nixpkgs.nixlore.dev>
In-Reply-To: <58233@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233/commits/76d26834c7c187f1c9d30989493ebfee3ed0b3b0
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/giada/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
index e5d6c5fa42ac..1432c6dea221 100644
--- a/pkgs/applications/audio/giada/default.nix
+++ b/pkgs/applications/audio/giada/default.nix
@@ -64,8 +64,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir $out
-    cp giada $out
+    install -Dm555 ./giada $out/bin/giada
   '';
 
   # you need to create $HOME/.giada/midimaps directory for midi assignment
