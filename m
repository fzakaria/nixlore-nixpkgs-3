From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 11:50:58 +0000
Message-ID: <61978.c497938283@nixpkgs.nixlore.dev>
In-Reply-To: <61978@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#issuecomment-497938283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following should work

```patch
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -130,6 +130,7 @@
     dconf
     gdk_pixbuf
     gobject-introspection
+    python3.pkgs.pygobject3 # for pygobject overrides
     gtk2
     gtk3
     isocodes
@@ -140,6 +141,11 @@
     wayland
   ];
 
+  makeFlags = [
+    # build does not make the path relative to prefix
+    "pyoverridesdir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
+  ];
+
   enableParallelBuilding = true;
 
   doCheck = false; # requires X11 daemon
```

see https://github.com/ibus/ibus/blob/82a728de97308f6ce36c814e30a292f96e76cc13/configure.ac#L432 and https://github.com/ibus/ibus/blob/82a728de97308f6ce36c814e30a292f96e76cc13/bindings/pygobject/Makefile.am#L35

but it does not:

```
 /nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/bin/mkdir -p '/nix/store/pa0s4y6dw95zlbqp3ysfbq2vfwjd470h-python3.7-pygobject-3.32.1/lib/python3.7/site-packages/gi/overrides'
 /nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/bin/install -c -m 644 gi/overrides/IBus.py '/nix/store/pa0s4y6dw95zlbqp3ysfbq2vfwjd470h-python3.7-pygobject-3.32.1/lib/python3.7/site-packages/gi/overrides'
/nix/store/bv1lw6a2kw0mn2y3lxhi43180idx6sp9-coreutils-8.31/bin/install: cannot create regular file '/nix/store/pa0s4y6dw95zlbqp3ysfbq2vfwjd470h-python3.7-pygobject-3.32.1/lib/python3.7/site-packages/gi/overrides/IBus.py': Permission denied
```

**Edit:** the issue is that we still build Python 2 library so we actually need to override `py2overridesdir`:

https://github.com/ibus/ibus/blob/82a728de97308f6ce36c814e30a292f96e76cc13/configure.ac#L436

https://github.com/ibus/ibus/blob/82a728de97308f6ce36c814e30a292f96e76cc13/bindings/pygobject/Makefile.am#L29
