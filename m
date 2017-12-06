From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Wed, 06 Dec 2017 01:10:22 +0000
Message-ID: <32365.rc155123329@nixpkgs.nixlore.dev>
In-Reply-To: <32365.patch.f33a513d2b1f@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev> <32365.patch.f33a513d2b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#discussion_r155123329
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -126,7 +126,7 @@ let
>        '';
>  
>    throwEvalHelp = { reason , errormsg ? "" }:
> -    throw (''
> +    (if reason != "unknown-meta" then throw else (x : builtins.trace x true)) (''

I'd be tempted to make this configurable so we can highlight or ignore certain conditions depending on what we're testing for:


***updated***

```diff
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 03a85633ed6..6e97ca7534d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -125,11 +125,17 @@ let
 
       '';
 
-  throwEvalHelp = { reason , errormsg ? "" }:
-    throw (''
-      Package ‘${attrs.name or "«name-missing»"}’ in ${pos_str} ${errormsg}, refusing to evaluate.
+  handleEvalIssue = { reason , errormsg ? "" }:
+    let
+      msg = ''
+        Package ‘${attrs.name or "«name-missing»"}’ in ${pos_str} ${errormsg}, refusing to evaluate.
 
-      '' + ((builtins.getAttr reason remediation) attrs));
+      '' + (builtins.getAttr reason remediation) attrs;
+
+      handler = if config ? "handleEvalIssue"
+        then config.handleEvalIssue reason
+        else throw;
+    in handler msg;
 
   metaTypes = with lib.types; rec {
     # These keys are documented
@@ -192,7 +198,7 @@ let
   validityCondition =
          let v = checkValidity attrs;
          in if !v.valid
-           then throwEvalHelp (removeAttrs v ["valid"])
+           then handleEvalIssue (removeAttrs v ["valid"])
            else true;
 
 in
```

usage:

```nix
          handleEvalIssue = reason: errormsg:
            if reason == "unknown-meta"
              then abort errormsg
              else builtins.trace errormsg true;
```
