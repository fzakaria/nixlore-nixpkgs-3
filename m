From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riot-web: see if dropping hydraPlatforms causes ofborg to realize it changed.
Date: Wed, 30 Jan 2019 19:01:20 +0000
Message-ID: <54957.patch.c7ba1c5d25fb@nixpkgs.nixlore.dev>
In-Reply-To: <54957@nixpkgs.nixlore.dev>
References: <54957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54957/commits/c7ba1c5d25fb81ff27910ea9b894e1a443ee0c1a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/riot/riot-web.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
index d9f26fa72b0f..32b7a725bade 100644
--- a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
+++ b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
+    (bogus change)
     mkdir -p $out/
     cp -R . $out/
     ${lib.optionalString (conf != null) "ln -s ${configFile} $out/config.json"}
@@ -22,6 +23,5 @@ stdenv.mkDerivation rec {
     maintainers = with stdenv.lib.maintainers; [ bachp ];
     license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
-    hydraPlatforms = [];
   };
 }
