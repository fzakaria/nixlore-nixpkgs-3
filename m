From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/bulwark: plugin signing escape test
Date: Fri, 16 Oct 2026 17:47:18 +0000
Message-ID: <574920.patch.ae958dfef065@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/ae958dfef065aac6733f0cf20a71e0cb8ec3799d
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index f32b5f3dedf2..d489b8a65739 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -989,7 +989,7 @@ in
 
                     with open(sys.argv[1], "r") as key_file:
                       key = json.load(key_file)["secretKey"]
-                      statement = sys.argv[2]
+                      statement = sys.argv[2].replace('"', '\\"')
 
                       print(json.dumps({"alg": "mldsa65-ed25519", "statement": statement, "signature": sign_plugin_statement(key, statement)}))
                   '';
