From: =?utf-8?q?Hendrik_H=C3=BCls?= <151649116+hendrik-huels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reylo.reylo: init at 0.0.1
Date: Tue, 15 Dec 2026 20:07:51 +0000
Message-ID: <602931.patch.318a0ee58308@nixpkgs.nixlore.dev>
In-Reply-To: <602931@nixpkgs.nixlore.dev>
References: <602931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602931/commits/318a0ee583085a755e7002bc9289d5677fc9c7a2
X-GitHub-Login: hendrik-huels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4a88f6cb3cb9..a820f0864680 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4057,6 +4057,21 @@ let
         };
       };
 
+      reylo.reylo = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "reylo";
+          publisher = "reylo";
+          version = "0.0.1";
+          hash = "sha256-qLHmvRMAtzoyppvfFKFfJgg0wvB1e0qQgbn48GPT+9U=";
+        };
+        meta = {
+          description = "SQL errors, inferred types, completion and go-to-definition from your database";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=reylo.reylo";
+          homepage = "https://github.com/reylosql/reylo";
+          license = lib.licenses.mit;
+        };
+      };
+
       rioj7.commandonallfiles = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "commandOnAllFiles";
