From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/forgejo: fix v17.0.4/v15.0.14 compat
Date: Thu, 17 Dec 2026 20:35:22 +0000
Message-ID: <603918.patch.43350a4c0892@nixpkgs.nixlore.dev>
In-Reply-To: <603918@nixpkgs.nixlore.dev>
References: <603918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603918/commits/43350a4c0892370b16f7d0d99263aab8038f16b5
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POST /user/keys requires basic auth now to prevent access token
priviledge escalation.

https://codeberg.org/forgejo/forgejo/pulls/15690/commits/5fbf8e90f022b791ffc2a3cb29ada12ffd3c0d3d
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
 
