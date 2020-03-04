From: "Alexander Bakker" <ab@alexbakker.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: use pyhome instead of pythonpath for uwsgi vassals
Date: Wed, 04 Mar 2020 19:22:07 +0000
Message-ID: <81752.patch.7bbf7fa6936f@nixpkgs.nixlore.dev>
In-Reply-To: <81752@nixpkgs.nixlore.dev>
References: <81752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81752/commits/7bbf7fa6936fcec1de0241bb301a2a155e59664b
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/uwsgi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index 3481b5e60403..4b74c329e3dc 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -32,7 +32,7 @@ let
               inherit plugins;
             } // removeAttrs c [ "type" "pythonPackages" ]
               // optionalAttrs (python != null) {
-                pythonpath = "${pythonEnv}/${python.sitePackages}";
+                pyhome = "${pythonEnv}";
                 env =
                   # Argh, uwsgi expects list of key-values there instead of a dictionary.
                   let env' = c.env or [];
