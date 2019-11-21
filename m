From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Thu, 21 Nov 2019 09:58:00 +0000
Message-ID: <73810.c557008979@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-557008979
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer thank you for the fast response! I can't seem to get this to work using my install method - applying the patch adds to the rpath of `Microsoft.Python.LanguageServer` - but doesn't add to the path of `System.Globalization.Native.so` or `System.Security.Cryptography.Native.OpenSsl.so`.

When I directly run autopatchElf on both those files in one of the hooks it doesn't seem to modify the rpaths either.

This fixes _my_ problem:
```
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -104,11 +104,11 @@ autoPatchelfFile() {
     local interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
     if isExecutable "$toPatch"; then
         patchelf --set-interpreter "$interpreter" "$toPatch"
-        if [ -n "$runtimeDependencies" ]; then
-            for dep in $runtimeDependencies; do
-                rpath="$rpath${rpath:+:}$dep/lib"
-            done
-        fi
+    fi
+    if [ -n "$runtimeDependencies" ]; then
+        for dep in $runtimeDependencies; do
+            rpath="$rpath${rpath:+:}$dep/lib"
+        done
     fi
 ```
...but I don't know the repercussions that might have elsewhere.
