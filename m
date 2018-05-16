From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATK gobject introspection broken on macOS
Date: Wed, 16 May 2018 21:52:29 +0000
Message-ID: <40599.c389677680@nixpkgs.nixlore.dev>
In-Reply-To: <40599@nixpkgs.nixlore.dev>
References: <40599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40599#issuecomment-389677680
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's still an issue but maybe we're getting closer.

With patches:


```
** (.redshift-gtk-wrapped:18980): WARNING **: 16:51:48.373: Failed to load shared library '/nix/store/j5vlkkv64p7ppq27j4xvh7qn5aihlc5z-atk-2.28.1/lib/@rpath/libatk-1.0.0.dylib' referenced by the typelib: dlopen(/nix/store/j5vlkkv64p7ppq27j4xvh7qn5aihlc5z-atk-2.28.1/lib/@rpath/libatk-1.0.0.dylib, 9): image not found
```

Without patches:

```
** (.redshift-gtk-wrapped:15156): WARNING **: 16:50:21.527: Failed to load shared library '@rpath/libatk-1.0.0.dylib' referenced by the typelib: dlopen(@rpath/libatk-1.0.0.dylib, 9): image not found
```

So the patches are probably still needed, they just need to overwrite the @rpath part.
