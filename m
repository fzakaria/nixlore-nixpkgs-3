From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.totem can't parallel-build
Date: Sun, 15 Jul 2018 11:27:07 +0000
Message-ID: <43518.c405084738@nixpkgs.nixlore.dev>
In-Reply-To: <43518@nixpkgs.nixlore.dev>
References: <43518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43518#issuecomment-405084738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah

```
error: Package `Totem-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories
```

is still the issue with the Vala plug-ins. I am not sure why I thought it has been fixed. 

Re-adding the following should fix it.

```diff
--- a/pkgs/desktops/gnome-3/core/totem/default.nix
+++ b/pkgs/desktops/gnome-3/core/totem/default.nix
@@ -34,6 +34,10 @@
 
   mesonFlags = [
     "-Dwith-nautilusdir=lib/nautilus/extensions-3.0"
+    # https://bugs.launchpad.net/ubuntu/+source/totem/+bug/1712021
+    # https://bugzilla.gnome.org/show_bug.cgi?id=784236
+    # https://github.com/mesonbuild/meson/issues/1994
+    "-Denable-vala=no"
   ];
 
   wrapPrefixVariables = [ "PYTHONPATH" ];
```
