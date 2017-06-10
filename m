From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] grammalecte: fix "no module named 'bottle'" with gramalected
Date: Sat, 10 Jun 2017 21:22:44 +0000
Message-ID: <26505.patch.4e17897b12e2@nixpkgs.nixlore.dev>
In-Reply-To: <26505@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505/commits/4e17897b12e23d70c115c259bdd62bff84b6e14f
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 480bcaa04d27..9e7061a4b9f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11819,9 +11819,7 @@ in {
     postInstall = ''
       mkdir $out/bin
       cp $out/cli.py $out/bin/gramalecte
-      cp $out/server.py $out/bin/gramalected
       chmod a+rx $out/bin/gramalecte
-      chmod a+rx $out/bin/gramalected
     '';
 
    meta = {
