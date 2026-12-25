From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: Font rendering broken on aarch64 machines, may affect all flutter apps
Date: Fri, 25 Dec 2026 22:27:37 +0000
Message-ID: <573374.c8077930312@nixpkgs.nixlore.dev>
In-Reply-To: <573374@nixpkgs.nixlore.dev>
References: <573374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573374#issuecomment-8077930312
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225222737.SAQ7aAPNNzrqYTo7Uo30FnsWxc5VVrERJvKl2vgi8sc@z>

after running

```shell
git clone https://github.com/localsend/localsend
cd localsend
git checkout v1.19.1
nix-shell -p yq --run "yq . ./pubspec.lock" > /home/phil/src/nixpkgs/.worktree/localsend-flutter3.50/pkgs/by-name/lo/localsend/pubspec.lock.json
```

and specifying a hash for `desktop_drop`:
```diff
diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index aeb6be90435e..d5dcc0ebd573 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -41,6 +41,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     device_apps = "sha256-oreTBOYh4J2N4HhY2gxNwwxfl1OSAZRH1GOeVrH8LG8=";
     pasteboard = "sha256-lJA5OWoAHfxORqWMglKzhsL1IFr9YcdAQP/NVOLYB4o=";
     permission_handler_windows = "sha256-+TP3neqlQRZnW6BxHaXr2EbmdITIx1Yo7AEn5iwAhwM=";
+    desktop_drop = "sha256-1NDtCXAEFM0zJGSYg3EEjJY0gKsRuFRCi3yzCqmy9Y0=";
   };
 
   postPatch = ''
```

I still get the same error as before.


I looked at the final diff after the LLM did its thing:
```diff
diff --git a/pkgs/by-name/lo/localsend/pubspec.lock.json b/pkgs/by-name/lo/localsend/pubspec.lock.json
index f6161ecc8d3c..1ea223ffc1ab 100644
--- a/pkgs/by-name/lo/localsend/pubspec.lock.json
+++ b/pkgs/by-name/lo/localsend/pubspec.lock.json
@@ -1085,6 +1085,16 @@
       "source": "hosted",
       "version": "6.1.0"
     },
+    "listen": {
+      "dependency": "transitive",
+      "description": {
+        "name": "listen",
+        "sha256": "47501a08016a43fcad79252439d723f50f14f88fa7bfd8a177e0a417e5c9e1f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "local_hero": {
       "dependency": "transitive",
       "description": {
```

it's the dependency breaking the build. but what's weird is that upstream does not contain this dependency in its lock file (both at `v1.19.1` and on `main`), and after digging for a bit I saw [this notice in the readme](https://github.com/localsend/localsend/blob/0ec50e5829e8cdb3e8b53379b25edccbdb42f47d/README.md?plain=1#L152) with [this file](https://github.com/localsend/localsend/blob/0ec50e5829e8cdb3e8b53379b25edccbdb42f47d/.fvmrc). Upstream also tried to upgrade to flutter 3.47 but they [reverted hte change](https://github.com/localsend/localsend/pull/3717).

I looked at [fluffychat](https://github.com/krille-chan/fluffychat) as a point of comparaison  and they do have the `listen` dependency in their lockfile, and they have flutter 3.50 in their `fvmrc` file (for their latest release, but not the previous one).

I am guessing the `listen` dependency is needed to build on flutter 3.50 (or some other dependency requires it), but since upstream is stuck on flutter 3.47 they do not need it in their lock file.

Does this mean this nix package is stuck for aarch64? should it be marked as broken?
