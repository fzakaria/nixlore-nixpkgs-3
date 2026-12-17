From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/forgejo: fix v17.0.4/v15.0.14 compat
Date: Thu, 17 Dec 2026 21:17:27 +0000
Message-ID: <603933.patch.33d47abb4821@nixpkgs.nixlore.dev>
In-Reply-To: <603933@nixpkgs.nixlore.dev>
References: <603933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603933/commits/33d47abb48218d1ce5b53d89b903d94f9ddf6605
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POST /user/keys requires basic auth now to prevent access token
privilege escalation.

https://codeberg.org/forgejo/forgejo/pulls/15690/commits/5fbf8e90f022b791ffc2a3cb29ada12ffd3c0d3d

(cherry picked from commit ccca687734b120c2367b205129269d84b9f23b15)
---
 nixos/tests/forgejo.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 7c39fac06e47..f941a5232a53 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -213,9 +213,8 @@ let
           )
 
           server.succeed(
-              "curl --fail -X POST http://localhost:3000/api/v1/user/keys "
+              "curl --fail -X POST http://test:totallysafe@localhost:3000/api/v1/user/keys "
               + "-H 'Accept: application/json' -H 'Content-Type: application/json' "
-              + f"-H 'Authorization: token {api_token}'"
               + ' -d \'{"key":"${snakeOilPublicKey}","read_only":true,"title":"SSH"}\'''
           )
 
