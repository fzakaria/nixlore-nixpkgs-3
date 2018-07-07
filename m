From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Sat, 07 Jul 2018 20:05:51 +0000
Message-ID: <42103.c403239911@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#issuecomment-403239911
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple things to correct again, I hope you don't mind the constant back-and-forth! Here's a patch:

```diff
diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
index 64bc20fc11a..d115d1ae1d2 100644
--- a/pkgs/applications/misc/glava/default.nix
+++ b/pkgs/applications/misc/glava/default.nix
@@ -30,10 +30,14 @@ let
     #!${stdenv.shell}
     case "$1" in
       --copy-config)
-        cp -r --no-preserve=all $out/etc/xdg/glava ~/.config/glava
+        # The binary would symlink it, which won't work in Nix because the
+        # garbage collector will eventually remove the original files after
+        # updates
+        echo "Nix wrapper: Copying glava config to ~/.config/glava"
+        cp -r --no-preserve=all @out@/etc/xdg/glava ~/.config/glava
         ;;
       *)
-        $out/usr/bin/glava $@
+        exec @out@/bin/.glava-unwrapped "$@"
     esac
   '';
 in
@@ -77,11 +81,14 @@ in
 
     fixupPhase = ''
       mkdir -p $out/bin
-      patchelf \
-        --set-rpath "$(patchelf --print-rpath $out/usr/bin/glava):${makeLibraryPath [ libGL ]}" \
-        $out/usr/bin/glava
-      cp ${wrapperScript} $out/bin/glava
-      substituteInPlace $out/bin/glava --replace "\$out" "$out"
+      mv $out/usr/bin/glava $out/bin/.glava-unwrapped
+      rm -rf $out/usr
+
+      patchelf $out/bin/.glava-unwrapped \
+        --set-rpath "$(patchelf --print-rpath $out/bin/.glava-unwrapped):${makeLibraryPath [ libGL ]}" \
+
+      substitute ${wrapperScript} $out/bin/glava --subst-var out
+      chmod +x $out/bin/glava
     '';
 
     meta = with stdenv.lib; {
```

Things to note:
- Using `@out@` in the wrapper, substituting with `--subst-var out` which automatically replaces it with the value of `$out`
- Added comments and echo to the wrapper
- Using `exec` and `"$@"` instead of `$@` to correctly handle arguments with spaces
- Removing `$out/usr` again, had to use `rm -rf` after all heh
