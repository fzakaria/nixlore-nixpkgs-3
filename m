From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Fri, 09 Sep 2022 01:04:20 +0000
Message-ID: <56943.c1241385532@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1241385532
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/nixos/nixpkgs/commit/71cbf3b809b5a380d3434171ba5caabffdafb919

gobject-introspection has to in nativeBuildInputs for the hook to work properly

if a typelib from gobject-introspection is needed then gobject-introspection has to be added to buildInputs (until https://github.com/NixOS/nixpkgs/pull/189215 is in master)

```
$ pwd
/nix/store/j68vcd82l5xx76jqida4zqk0nw55b6cm-gobject-introspection-1.72.0/lib/girepository-1.0
$ \ls
cairo-1.0.typelib  DBusGLib-1.0.typelib    freetype2-2.0.typelib  GIRepository-2.0.typelib  GLib-2.0.typelib	GObject-2.0.typelib  Vulkan-1.0.typelib  xfixes-4.0.typelib  xlib-2.0.typelib
DBus-1.0.typelib   fontconfig-2.0.typelib  Gio-2.0.typelib	 GL-1.0.typelib	   GModule-2.0.typelib  libxml2-2.0.typelib  win32-1.0.typelib   xft-2.0.typelib     xrandr-1.3.typelib
```
