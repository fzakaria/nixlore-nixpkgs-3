From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: use absolute path for cairo GIR
Date: Sun, 21 Jan 2018 08:50:49 +0000
Message-ID: <34081.c359233259@nixpkgs.nixlore.dev>
In-Reply-To: <34081@nixpkgs.nixlore.dev>
References: <34081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34081#issuecomment-359233259
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: @jtojnar I can confirm that this patch works.

Running
```
env -i HOME=$HOME DISPLAY=:1  \
GI_TYPELIB_PATH='/nix/store/ir2qdvcbj3zbgsicq3cdi2ccschxilw1-pango-1.40.14/lib/girepository-1.0:/nix/store/v8ypi220jcdj3hvw55cjk6b29nin7l1j-gdk-pixbuf-2.36.7/lib/girepository-1.0:/nix/store/3drjms2mf82595cnrlqfikh0x1ifdx5s-gobject-introspection-1.54.1/lib/girepository-1.0:/nix/store/ir2qdvcbj3zbgsicq3cdi2ccschxilw1-pango-1.40.14/lib/girepository-1.0' \
"/nix/store/4s4ca0dja51x7i4r5xvanyqb8k0cvz26-awesome-4.2/bin/.awesome-wrapped"  \
--search /nix/store/21izsmmbpkbpfqlzqzdld9ihg5mz9djb-lgi-0.9.1/share/lua/5.2 \
--search /nix/store/21izsmmbpkbpfqlzqzdld9ihg5mz9djb-lgi-0.9.1/lib/lua/5.2
```
fails with "Failed to load shared library 'libcairo-gobject.so.2' referenced by the typelib: libcairo-gobject.so.2", as expected. The above is just the "normal" in-tree awesome without the `makeWrapper`-wrapper (and with some other unnecessary stuff that the wrapper does also removed).
Then I built the patched `gobjectIntrospection` and added `result/lib/girepository-1.0/:` to the beginning of `GI_TYPELIB_PATH`, so that the new `cairo-1.0.typelib` is used. This resulted in awesome successfully starting.

@jtojnar Thank you for the fix and thank you for coming up with a fix so quickly.
