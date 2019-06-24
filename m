From: "Jakub Piecuch" <j.piecuch96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add applyOptional field to options, use it in mkAliasOptionModule
Date: Mon, 24 Jun 2019 07:30:43 +0000
Message-ID: <63719.patch.18d4dc2d0c24@nixpkgs.nixlore.dev>
In-Reply-To: <63719@nixpkgs.nixlore.dev>
References: <63719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63719/commits/18d4dc2d0c24fb5cbd791c07a5a08cfb43ff2035
X-GitHub-Login: j-piecuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #63693.
---
 lib/modules.nix | 5 ++++-
 lib/options.nix | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0869eae1982b..07b311ec9a25 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -327,7 +327,9 @@ rec {
       # function to the merged value.  This allows options to yield a
       # value computed from the definitions.
       value =
-        if !res.isDefined then
+        if opt.applyOptional or false then
+          opt.apply res.optionalValue
+        else if !res.isDefined then
           throw "The option `${showOption loc}' is used but not defined."
         else if opt ? apply then
           opt.apply res.mergedValue
@@ -719,6 +721,7 @@ rec {
         inherit visible;
         description = "Alias of <option>${showOption to}</option>.";
         apply = x: use (toOf config);
+        applyOptional = true;
       });
       config = mkMerge [
         {
diff --git a/lib/options.nix b/lib/options.nix
index d2eae3ae3a98..958b4b2a4d5c 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -42,6 +42,11 @@ rec {
     type ? null,
     # Function that converts the option value to something else.
     apply ? null,
+    # Whether the apply function should be applied even if the option
+    # isn't defined. If `applyOptional' is true, the function is applied
+    # to an optional value, i.e. an empty attrset or an attrset with
+    # a single attribute `value'.
+    applyOptional ? false,
     # Whether the option is for NixOS developers only.
     internal ? null,
     # Whether the option shows up in the manual.
