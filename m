From: "kowey" <kowey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin x11/opengl: only copy subset of pkgconfigs
Date: Sun, 03 Nov 2013 16:47:06 +0000
Message-ID: <1165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1165
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy only the pc files related to X11 and OpenGL.

This should allow us to build our own version of libraries like
cairo without having the native ones be accidentally dynamically
linked in to things that depend on them.

Before this patch if we `dyldinfo -dylibs libpangocairo` we can
see that it was dynamically linked against the OS X (but seemingly
built against include files from the nix one, as we would get a
runtime complaint about missing symbols)

---

This fixes an issues I was experiencing where if I ran graphviz from a GUI app (but not when I ran it from the terminal), I would get a complaint like this:

```
dyld: lazy symbol binding failed: Symbol not found: _cairo_quartz_font_face_create_for_cgfont
Referenced from: /nix/store/xbbaz0qyjcqp0pgnhw6akdwnws74b2yr-pango-1.32.5/lib/libpangocairo-1.0.0.dylib
Expected in: flat namespace

dyld: Symbol not found: _cairo_quartz_font_face_create_for_cgfont
Referenced from: /nix/store/xbbaz0qyjcqp0pgnhw6akdwnws74b2yr-pango-1.32.5/lib/libpangocairo-1.0.0.dylib
Expected in: flat namespace
```

And further inspection of that dylib would reveal /usr/X11/lib/libcairo…

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1165
base-commit: 795753bbc6ceece3fabcdcaca24010f62538b77c
