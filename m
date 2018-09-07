From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: Improve overrideExisting implementation
Date: Fri, 07 Sep 2018 19:55:07 +0000
Message-ID: <46336.patch.5cfdec6e9457@nixpkgs.nixlore.dev>
In-Reply-To: <46336@nixpkgs.nixlore.dev>
References: <46336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46336/commits/5cfdec6e94574e8e08068e2de5e8ef2a375bb894
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 1e4142562fa6..9bac69af34f3 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -440,7 +440,7 @@ rec {
       => { a = { b = 6; d = 2; }; }
   */
   overrideExisting = old: new:
-    old // listToAttrs (map (attr: nameValuePair attr (attrByPath [attr] old.${attr} new)) (attrNames old));
+    mapAttrs (name: value: new.${name} or value) old;
 
   /* Get a package output.
      If no output is found, fallback to `.out` and then to the default.
