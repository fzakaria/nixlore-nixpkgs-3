From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Sat, 21 Dec 2019 15:47:03 +0000
Message-ID: <58606.c568190633@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-568190633
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To check target_triple's existence…
```diff
diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 795b52d0f59..157485fda4d 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -213,13 +213,13 @@ preInstall() {

 postInstall() {
     # Move runtime libraries to $lib.
-    if [[ -d "$out/$target_triple/lib" && -n "$(ls -A $out/$target_triple/lib)" ]]; then
+    if [[ -n "$target_triple" && -d "$out/$target_triple/lib" && -n "$(ls -A $out/$target_triple/lib)" ]]; then
         moveToOutput "$target_triple/lib/lib*.so*" "$lib"
         moveToOutput "$target_triple/lib/lib*.la" "$lib"
         moveToOutput "$target_triple/lib/lib*.dylib" "$lib"
         mv "$lib/$target_triple"/lib/* "$lib/lib/"
         rmdir -p --ignore-fail-on-non-empty "$lib/$target_triple/lib" || :
-    elif [[ -d "$out/$target_triple/lib64" && -n "$(ls -A $out/$target_triple/lib64)" ]]; then
+    elif [[ -n "$target_triple" && -d "$out/$target_triple/lib64" && -n "$(ls -A $out/$target_triple/lib64)" ]]; then
         moveToOutput "$target_triple/lib64/lib*.so*" "$lib"
         moveToOutput "$target_triple/lib64/lib*.la" "$lib"
         moveToOutput "$target_triple/lib64/lib*.dylib" "$lib"
```

What else is missing for this not to be WIP anymore?
