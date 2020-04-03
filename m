From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 03 Apr 2020 23:09:38 +0000
Message-ID: <83618.c608785091@nixpkgs.nixlore.dev>
In-Reply-To: <83618@nixpkgs.nixlore.dev>
References: <83618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83618#issuecomment-608785091
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection on darwin is failing at checks
```
The output from the failed tests:

60/60 gitypelibtest                           FAIL     0.08 s (killed by signal 5 SIGTRAP)

--- command ---
09:28:43 GI_TYPELIB_PATH='/private/tmp/nix-build-gobject-introspection-1.64.0.drv-0/gobject-introspection-1.64.0/build/gir:/private/tmp/nix-build-gobject-introspection-1.64.0.drv-0/gobject-introspection-1.64.0/build/tests:/private/tmp/nix-build-gobject-introspection-1.64.0.drv-0/gobject-introspection-1.64.0/build/tests/scanner' LD_LIBRARY_PATH='/private/tmp/nix-build-gobject-introspection-1.64.0.drv-0/gobject-introspection-1.64.0/build/tests/scanner' /private/tmp/nix-build-gobject-introspection-1.64.0.drv-0/gobject-introspection-1.64.0/build/tests/repository/gitypelibtest
--- stderr ---

** (process:44393): WARNING **: 09:28:43.718: Failed to load shared library '/nix/store/xrafc1lfp5xd3mn19bp08p71f50xnysw-gobject-introspection-1.64.0/lib/libregress-1.0.dylib' referenced by the typelib: dlopen(/nix/store/xrafc1lfp5xd3mn19bp08p71f50xnysw-gobject-introspection-1.64.0/lib/libregress-1.0.dylib, 9): image not found
-------
```
