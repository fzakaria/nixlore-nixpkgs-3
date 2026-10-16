From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/bulwark: plugin signing try escaping
Date: Fri, 16 Oct 2026 17:47:18 +0000
Message-ID: <574920.patch.14d8fa025ee3@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/14d8fa025ee340008fc2f791fc011b8d51efcf4a
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index f32b5f3dedf2..03ad6d36949a 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -991,13 +991,15 @@ in
                       key = json.load(key_file)["secretKey"]
                       statement = sys.argv[2]
 
-                      print(json.dumps({"alg": "mldsa65-ed25519", "statement": statement, "signature": sign_plugin_statement(key, statement)}))
+                      print(json.dumps({"alg": "mldsa65-ed25519", "statement": statement, "signature": sign_plugin_statement(key, statement.replace('"', '\"'))}))
                   '';
                 in
                 ''
                   bundleHash=$(sha256sum ${plugin.package.outPath}/index.js | cut -d " " -f 1)
                   statement=$(echo ${escapeShellArg (toString (lib.toJSON statement))} | ${pkgs.jq}/bin/jq -c --arg bundleHash "$bundleHash" '{id, version, "bundleHash": $bundleHash, tier, permissions, httpOrigins, apiPostPaths, frameOrigins, credentials}')
                   ${plugin_statement_signer} ${pluginSigningPQKeyFile} $(echo $statement) > ${plugin.package.pluginName}.sig.json
+
+                  cat ${plugin.package.pluginName}.sig.json
                 ''
               ) cfg.plugins
             )
