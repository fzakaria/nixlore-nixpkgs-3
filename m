From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] check-meta.nix: simplify and generalize doc string generation somewhat
Date: Sun, 05 Aug 2018 19:41:04 +0000
Message-ID: <44518.patch.5b4134ae1833@nixpkgs.nixlore.dev>
In-Reply-To: <44518@nixpkgs.nixlore.dev>
References: <44518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44518/commits/5b4134ae1833314e59175a4fb961a4e3355c80df
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 84 +++++++++++++++---------------
 1 file changed, 43 insertions(+), 41 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7a54b974c0d1..63c0d5a69afc 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -57,7 +57,7 @@ let
 
   # Check whether unfree packages are allowed and if not, whether the
   # package has an unfree license and is not explicitely allowed by the
-  # `allowUNfreePredicate` function.
+  # `allowUnfreePredicate` function.
   hasDeniedUnfreeLicense = attrs:
     !allowUnfree &&
     hasLicense attrs &&
@@ -77,54 +77,56 @@ let
   pos_str = meta.position or "«unknown-file»";
 
   remediation = {
-    unfree = remediate_whitelist "Unfree";
-    broken = remediate_whitelist "Broken";
-    unsupported = remediate_whitelist "UnsupportedSystem";
     blacklisted = x: "";
+    broken = remediate_whitelist "Broken";
     insecure = remediate_insecure;
+    unfree = remediate_unfree;
     unknown-meta = x: "";
+    unsupported = remediate_whitelist "UnsupportedSystem";
   };
-  remediate_whitelist = allow_attr: attrs:
-    ''
-      a) For `nixos-rebuild` you can set
-        { nixpkgs.config.allow${allow_attr} = true; }
-      in configuration.nix to override this.
-
-      b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
-        { allow${allow_attr} = true; }
-      to ~/.config/nixpkgs/config.nix.
-    '';
 
-  remediate_insecure = attrs:
-    ''
+  remediate_nix = allow_attr: attrs: let
+    name = attrs.name or "«name-missing»";
+  in ''
+    a) For `nixos-rebuild` you can ‘${name}’ to
+       `nixpkgs.config.permitted${allow_attr}Packages` in the configuration.nix,
+       like so:
+
+       {
+         nixpkgs.config.permitted${allow_attr}Packages = [
+           "${name}"
+         ];
+       }
+
+    b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
+       ‘${name}’ to `permitted${allow_attr}Packages` in
+       ~/.config/nixpkgs/config.nix, like so:
+
+       {
+         permitted${allow_attr}Packages = [
+           "${name}"
+         ];
+       }
+  '';
 
-      Known issues:
-    '' + (lib.concatStrings (map (issue: " - ${issue}\n") attrs.meta.knownVulnerabilities)) + ''
-
-        You can install it anyway by whitelisting this package, using the
-        following methods:
-
-        a) for `nixos-rebuild` you can add ‘${attrs.name or "«name-missing»"}’ to
-           `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
-           like so:
-
-             {
-               nixpkgs.config.permittedInsecurePackages = [
-                 "${attrs.name or "«name-missing»"}"
-               ];
-             }
-
-        b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
-        ‘${attrs.name or "«name-missing»"}’ to `permittedInsecurePackages` in
-        ~/.config/nixpkgs/config.nix, like so:
+  remediate_whitelist = allow_attr: attrs:
+      "You can whitelist all packages marked as ${allow_attr}, using the following methods:\n\n"
+    + remediate_nix allow_attr attrs;
 
-             {
-               permittedInsecurePackages = [
-                 "${attrs.name or "«name-missing»"}"
-               ];
-             }
+  remediate_predicate = allow_attr: attrs:
+      "You can install it anyway by whitelisting this package, using the following methods:\n\n"
+    + remediate_nix allow_attr attrs;
 
-      '';
+  remediate_insecure = attrs:
+      "\nKnown issues:\n"
+    + (lib.concatStrings (map (issue: " - ${issue}\n") attrs.meta.knownVulnerabilities))
+    + "\n"
+    + remediate_predicate "Insecure" attrs;
+
+  remediate_unfree = attrs:
+      remediate_predicate "Unfree" attrs
+    + "\n"
+    + remediate_whitelist "Unfree" attrs;
 
   handleEvalIssue = attrs: { reason , errormsg ? "" }:
     let
