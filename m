From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to override "disabled" attribute with overridePythonAttrs
Date: Thu, 14 Jan 2021 14:32:55 +0000
Message-ID: <48663.c760233872@nixpkgs.nixlore.dev>
In-Reply-To: <48663@nixpkgs.nixlore.dev>
References: <48663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-760233872
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that allow overriding `disabled` ?

Yes, this would allow overrides. The current issue with the `disabled` flag is, that it uses `throw` to abort the creation of the derivation. Using a `meta` attribute would delay the `throw` until the all overrides are applied and the final derivation is created.

> I think we should add a `meta.disabledBecause` to `stdenv` which is a string, or perhaps even a list of string. Usages such as Python's `disabled` could be replaced with that.

Instead of adding a separate `meta.disabledBecause` attribute, I suggest to extend the `meta.broken` attribute to include a cause. This would simplify the implementation, because all the infrastructure already exists. My suggestion would be to name it `meta.brokenBecause`. Setting this attribute should also imply `meta.broken = true`.

This should be the complete change required (without documentation):
```patch
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 160ca5d4e06..405552a5f43 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -53,7 +53,7 @@ let
     hasLicense attrs &&
     isUnfree (lib.lists.toList attrs.meta.license);

-  isMarkedBroken = attrs: attrs.meta.broken or false;
+  isMarkedBroken = attrs: attrs.meta.broken or false || attrs.meta.brokenBecause or null != null;

   hasUnsupportedPlatform = attrs:
     (!lib.lists.elem hostPlatform.system (attrs.meta.platforms or lib.platforms.all) ||
@@ -214,6 +214,7 @@ let
     platforms = listOf str;
     hydraPlatforms = listOf str;
     broken = bool;
+    brokenBecause = str;
     unfree = bool;
     unsupported = bool;
     insecure = bool;
@@ -281,8 +282,9 @@ let
       { valid = false; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }
     else if hasBlacklistedLicense attrs then
       { valid = false; reason = "blacklisted"; errormsg = "has a blacklisted license (‘${showLicense attrs.meta.license}’)"; }
-    else if !allowBroken && attrs.meta.broken or false then
-      { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
+    else if !allowBroken && isMarkedBroken attrs then
+      let because = if attrs.meta.brokenBecause or null != null then " because ${attrs.meta.brokenBecause}" else ""; in
+      { valid = false; reason = "broken"; errormsg = "is marked as broken${because}"; }
     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
       { valid = false; reason = "unsupported"; errormsg = "is not supported on ‘${hostPlatform.system}’"; }
     else if !(hasAllowedInsecure attrs) then
```

The `throw` call in `buildPythonPackage` would be replaced with the new attribute:
```patch
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 670c870f107..3916d274ba2 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -95,12 +95,6 @@

 , ... } @ attrs:

-
-# Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
-if disabled
-then throw "${name} not supported for interpreter ${python.executable}"
-else
-
 let
   inherit (python) stdenv;

@@ -171,6 +165,10 @@ let
       # default to python's platforms
       platforms = python.meta.platforms;
       isBuildPythonPackage = python.meta.platforms;
+      brokenBecause =
+        if disabled
+        then "interpreter ${python.executable} is not supported by this version"
+        else null;
     } // meta;
   } // lib.optionalAttrs (attrs?checkPhase) {
     # If given use the specified checkPhase, otherwise use the setup hook.
```

The resulting error messing for disabled packages will now look like this:
```
Package ‘python2.7-sqlparse-0.4.1’ in /nix/store/9d8sampmzi6z2s2kqj037j4xicvh73hq-source/pkgs/development/python-modules/sqlparse/default.nix:29 is marked as broken because interpreter python2.7 is not supported by this version, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
...
```
in contrast to the old message:
```
sqlparse-0.4.1 not supported for interpreter python2.7
```
