From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octave FLTK XFT issue
Date: Tue, 26 May 2015 13:27:49 +0000
Message-ID: <8007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8007
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure how exactly to resolve this issue.  I am doing the following:
```
$ nix-channel --list
nixpkgs http://nixos.org/channels/nixpkgs-unstable
$ nix-shell -p octave
<snip>
[nix-shell:~]$ octave
error: /nix/store/kj8ifnwp1yzqq0qbsdlh5dyca6hxwld5-octave-3.8.2/lib/octave/3.8.2/oct/x86_64-unknown-linux-gnu/PKG_ADD: /nix/store/kj8ifnwp1yzqq0qbsdlh5dyca6hxwld5-octave-3.8.2/lib/octave/3.8.2/oct/x86_64-unknown-linux-gnu/__init_fltk__.oct: failed to load: /nix/store/xrphy37w8lwa6wqvl57lnwg3h2l3zpcb-fltk-1.3.3/lib/libfltk_gl.so.1.3: undefined symbol: XGetUtf8FontAndGlyph
error: called from:
error:   /nix/store/kj8ifnwp1yzqq0qbsdlh5dyca6hxwld5-octave-3.8.2/lib/octave/3.8.2/oct/x86_64-unknown-linux-gnu/PKG_ADD at line 6, column 1
GNU Octave, version 3.8.2
Copyright (C) 2014 John W. Eaton and others.
This is free software; see the source code for copying conditions.
There is ABSOLUTELY NO WARRANTY; not even for MERCHANTABILITY or
FITNESS FOR A PARTICULAR PURPOSE.  For details, type 'warranty'.

Octave was configured for "x86_64-unknown-linux-gnu".

Additional information about Octave is available at http://www.octave.org.

Please contribute if you find this software useful.
For more information, visit http://www.octave.org/get-involved.html

Read http://www.octave.org/bugs.html to learn how to submit bug reports.
For information about changes from previous versions, type 'news'.

octave:1> figure
error: default graphics toolkit 'fltk' is not available!
error: base_graphics_toolkit::initialize: invalid graphics toolkit
error: called from:
error:   /nix/store/kj8ifnwp1yzqq0qbsdlh5dyca6hxwld5-octave-3.8.2/share/octave/3.8.2/m/plot/util/figure.m at line 94, column 9
octave:1>
```
The problem seems to be that Octave expects to find `XGetUtf8FontAndGlyph` in the `.so` file, but it isn't there.  From a brief search online, I found [this stackoverflow question](http://stackoverflow.com/questions/27941384/octave-cannot-find-fltk-xgetutf8fontandglyph-symbol) which seems to suggest that FLTK needs to be compiled with XFT support.  Because FLTK is using an unfamiliar (to me) derivation style, I was not sure how to achieve this, however.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8007
