From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doRename: use visible attribute
Date: Sun, 13 May 2018 12:52:18 +0000
Message-ID: <40435.patch.5539bff42094@nixpkgs.nixlore.dev>
In-Reply-To: <40435@nixpkgs.nixlore.dev>
References: <40435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40435/commits/5539bff42094ffdb9dddb633b740ea55b5bb40cd
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a bug.
---
 lib/modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6c8033322a54..b518e4de4bc6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -666,6 +666,7 @@ rec {
       { options = setAttrByPath from (mkOption {
           description = "Alias of <option>${showOption to}</option>.";
           apply = x: use (toOf config);
+          inherit visible;
         });
         config = {
           warnings =
