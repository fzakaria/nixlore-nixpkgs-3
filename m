From: "younsl" <younsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gfxstream
Date: Sat, 26 Dec 2026 13:10:52 +0000
Message-ID: <607201.c8093842648@nixpkgs.nixlore.dev>
In-Reply-To: <607201@nixpkgs.nixlore.dev>
References: <607201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607201#issuecomment-8093842648
X-GitHub-Login: younsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This started failing for me when the default darwin clang went from 21.1.8 to 23.1.7. IOSurfaceRef is already a pointer type, but MacNative.m declares the variable as a pointer to it, which gives four incompatible pointer type errors:

```diff
-    IOSurfaceRef* surface = (IOSurfaceRef*)iosurface;
+    IOSurfaceRef surface = (IOSurfaceRef)iosurface;
```

The surface comes in as a void pointer and is passed straight through, so this only corrects the type, not the value.

With this change, gfxstream 0.1.2 builds on aarch64-darwin at c6886d43. I only tested the build, not runtime behaviour.

On darwin this also blocks rutabaga_gfx, libkrun-efi, krunkit and podman.

Workaround until it is fixed:

```nix
gfxstream = prev.gfxstream.overrideAttrs (old: {
  postPatch = old.postPatch + ''
    substituteInPlace host/gl/glestranslator/EGL/MacNative.m \
      --replace-fail 'IOSurfaceRef* surface = (IOSurfaceRef*)iosurface;' 'IOSurfaceRef surface = (IOSurfaceRef)iosurface;'
  '';
});
```

The same fix was already used in https://github.com/anna-oake/nixos-config/pull/183.
