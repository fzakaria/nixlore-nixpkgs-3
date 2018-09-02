From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea: move meta to each package
Date: Sun, 02 Sep 2018 23:37:32 +0000
Message-ID: <45948.c417967768@nixpkgs.nixlore.dev>
In-Reply-To: <45948@nixpkgs.nixlore.dev>
References: <45948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45948#issuecomment-417967768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in favor of this, the duplicated meta is very ugly. I propose this instead, which has the same effect:

```diff
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 617484e5a40..37ca77d674f 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -18,7 +18,7 @@
 # Attributes inherit from specific versions
 , version, src
 , ...
-}:
+}@attrs:
 
 # We must build at least one type of libraries
 assert enableShared || enableStatic;
@@ -99,6 +99,7 @@ stdenv.mkDerivation {
     homepage = http://boost.org/;
     description = "Collection of C++ libraries";
     license = stdenv.lib.licenses.boost;
+    position = builtins.unsafeGetAttrPos "version" attrs;
 
     platforms = (if versionOlder version "1.59" then remove "aarch64-linux" else id) platforms.unix;
     maintainers = with maintainers; [ peti wkennington ];
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8af6d0e0400..5415ae3339c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -264,12 +264,12 @@ rec {
               hasOutput = out: builtins.elem out outputs;
             in [( lib.findFirst hasOutput null (["bin" "out"] ++ outputs) )];
         }
-        // attrs.meta or {}
         # Fill `meta.position` to identify the source location of the package.
         // lib.optionalAttrs (pos != null) {
           position = pos.file + ":" + toString pos.line;
         # Expose the result of the checks for everyone to see.
-        } // {
+        } // attrs.meta or {}
+        // {
           available = validity.valid
                    && (if config.checkMetaRecursively or false
                        then lib.all (d: d.meta.available or true) references
```

That is, enable the `meta` definition to override the default `position` value.
