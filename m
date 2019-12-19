From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: allow static build
Date: Thu, 19 Dec 2019 00:56:13 +0000
Message-ID: <75901.c567280047@nixpkgs.nixlore.dev>
In-Reply-To: <75901@nixpkgs.nixlore.dev>
References: <75901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75901#issuecomment-567280047
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone help me avoid mass rebuild?

The problem is that with `inherit enableShared;` in the derivation you add it to the environment variables. `nix-diff` can show it (called on the `.drv` files between your commits and the previous):

```
% nix-diff /nix/store/gh1il6ggfznnars706xpd4x4zs65ldnq-lua-5.2.4.drv /nix/store/ixhz51p4wldvqkii50649zg4pf0lj9wm-lua-5.2.4.drv
- /nix/store/gh1il6ggfznnars706xpd4x4zs65ldnq-lua-5.2.4.drv:{out}
+ /nix/store/ixhz51p4wldvqkii50649zg4pf0lj9wm-lua-5.2.4.drv:{out}
• The environments do not match:
    + enableShared=1
```

It is not necessary to add `enableShared` to the environment.

Try this diff as solution, putting it into `passthru` instead (I am on purpose using different `sharedEnabled` terminology there to distinguish the user "request" from what it was eventually built with):

```diff
diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 72c2a794ef0..f7967a156ca 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -42,7 +42,7 @@ in rec {
     sourceVersion = { major = "5"; minor = "2"; patch = "4"; };
     hash = "0jwznq0l8qg9wh5grwg07b5cy3lzngvl5m2nl1ikp6vqssmf9qmr";
   }).overrideAttrs (oldAttrs: rec {
-    patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else if oldAttrs.enableShared then [ dsoPatch52 ] else [ ];
+    patches = if stdenv.isDarwin then [ ./5.2.darwin.patch ] else if oldAttrs.passthru.enableShared then [ dsoPatch52 ] else [ ];
   });
 
   lua5_2_compat = lua5_2.override({
diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index f378c3d5eac..f9dd818f8cc 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -28,7 +28,6 @@ self = stdenv.mkDerivation rec {
 
   buildInputs = [ readline ];
 
-  inherit enableShared;
   inherit patches;
 
   # see configurePhase for additional flags (with space)
@@ -103,6 +102,7 @@ self = stdenv.mkDerivation rec {
     withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
     pkgs = luaPackages;
     interpreter = "${self}/bin/lua";
+    sharedEnabled = enableShared;
   };
 
   meta = {
```

Even better would be to have a form of `override` function that allows us to get at the previous derivation arguments (as opposed to attributes), but I don't know if that's possible.
