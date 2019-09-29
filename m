From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sun, 29 Sep 2019 13:19:15 +0000
Message-ID: <69834.c536299818@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#issuecomment-536299818
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, I only meant that the fixes needed here are the same kind of fixes that I referenced.

So the patch will look something like this:
```diff
modified   drop-down-terminal@gs-extensions.zzrough.org/extension.js
@@ -15,6 +15,8 @@
 
 // Author: Stéphane Démurget <stephane.demurget@free.fr>
 
+imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/lib/girepository-1.0')
+
 const Lang = imports.lang;
 const Gettext = imports.gettext.domain("drop-down-terminal");
 const Mainloop = imports.mainloop;
@@ -653,7 +655,7 @@ const DropDownTerminalExtension = new Lang.Class({
         this._killingChild = false;
 
         // finds the forking arguments
-        let args = ["gjs", GLib.build_filenamev([Me.path, "terminal.js"]), Me.path];
+        let args = ["@gjs@/bin/gjs", GLib.build_filenamev([Me.path, "terminal.js"]), Me.path];
 
         // forks the process
         debug("forking '" + args.join(" ") + "'");
```
And then `@vte@` and `@gjs@` just needs to be replaced with the correct paths when building. We have a convenient utility for this. This will find occurrences of the names to the left surrounded with `@` and replace them with the expression to the right. So in nix eg. the package `vte` simply expands to its nix store path when used as a string (This can be seen in action using `nix eval nixpkgs.vte --raw`):
```nix
patches = [
  (substituteAll {
    src = ./fix_paths.patch;
    vte = vte;
    gjs = gnome3.gjs;
  }
```
Does that make sense?
