From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome Window Manager appends same options to command line upon restarts
Date: Thu, 02 May 2019 21:37:02 +0000
Message-ID: <60229.c488841377@nixpkgs.nixlore.dev>
In-Reply-To: <60229@nixpkgs.nixlore.dev>
References: <60229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60229#issuecomment-488841377
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@psychon I have tried this out and

> 1. awesomeWM would directly restart itself instead of the wrapper, I think.

That is correct, and in fact the issue of the repeated `--search` options disappears altogether

> 2. the output in tools like top would change, showing the real binary instead of the wrapper as the command being run (this could be an unintended side effect of dropping the `--argv0` argument).

This does not happen with my patch (see below) where I rename the executable the same way `wrapProgram` does, but I use `makeWrapper` *without* the `--argv0` argument.

(Incidentally, I have discovered that calling `awesome-client` creates a file `~/..awesome-client-wrapped_history`, obviously because of the wrapper)

```diff
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index fa86257a1a9..d18fe85e891 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -48,7 +48,10 @@ with luaPackages; stdenv.mkDerivation rec {
   LUA_PATH  = "${lgi}/share/lua/${lua.luaversion}/?.lua;;";
 
   postInstall = ''
-    wrapProgram $out/bin/awesome \
+    # Don't use wrapProgram or awesome will duplicate its arguments at every
+    # restart
+    mv "$out/bin/awesome" "$out/bin/.awesome-wrapped"
+    makeWrapper "$out/bin/.awesome-wrapped" "$out/bin/awesome" \
       --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --add-flags '--search ${lgi}/lib/lua/${lua.luaversion}' \
       --add-flags '--search ${lgi}/share/lua/${lua.luaversion}' \
```

What do you think? @dtzWill could this be merged (I already have the commit so submitting a PR would be quick)
