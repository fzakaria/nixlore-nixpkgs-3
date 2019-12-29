From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib: Inherit type for doRename options
Date: Sun, 29 Dec 2019 23:50:44 +0000
Message-ID: <76670.patch.eaf06f50b45e@nixpkgs.nixlore.dev>
In-Reply-To: <76670@nixpkgs.nixlore.dev>
References: <76670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76670/commits/eaf06f50b45ee13ca157f002bbe112828edf01bf
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 44db77b5d1c6..d3352959dbc7 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -717,12 +717,15 @@ rec {
       fromOpt = getAttrFromPath from options;
       toOf = attrByPath to
         (abort "Renaming error: option `${showOption to}' does not exist.");
+      toType = let opt = attrByPath to {} options; in if opt ? "type" then opt.type else null;
     in
     {
       options = setAttrByPath from (mkOption {
         inherit visible;
         description = "Alias of <option>${showOption to}</option>.";
         apply = x: use (toOf config);
+      } // optionalAttrs (toType != null) {
+        type = toType;
       });
       config = mkMerge [
         {
