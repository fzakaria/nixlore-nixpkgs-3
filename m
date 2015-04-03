From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: irrlicht: Compilation fails after mesa update to > 10 (nixos-unstable)
Date: Fri, 03 Apr 2015 16:26:31 +0000
Message-ID: <7152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7152
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the update of `mesa` to version > 10 [irrlicht](https://github.com/NixOS/nixpkgs/blob/f40fc0624d22dd4dc5c7e0ec99ec611be33c9d41/pkgs/development/libraries/irrlicht/default.nix) fails to compile due to changes in the API.

irrlicht is a 3D engine for games and is only used by two other packages in nixpkgs:
- [super-tux-kart](https://github.com/NixOS/nixpkgs/blob/e41a169a60f18f7102137510ff243fea295c0995/pkgs/games/super-tux-kart/default.nix)
- [minetest](https://github.com/NixOS/nixpkgs/blob/f40fc0624d22dd4dc5c7e0ec99ec611be33c9d41/pkgs/games/minetest/default.nix)

Here is the actual error when running `nix-env -i irrlicht-1.8-svn-3843`:

```
/include -DIRRLICHT_EXPORTS=1  -c -o COpenGLDriver.o COpenGLDriver.cpp
In file included from COpenGLDriver.h:25:0,
                 from COpenGLDriver.cpp:5:
COpenGLExtensionHandler.h:1180:3: error: 'PFNGLBLENDEQUATIONPROC' does not name a type
   PFNGLBLENDEQUATIONPROC pGlBlendEquation;
   ^
COpenGLExtensionHandler.h: In member function 'void irr::video::COpenGLExtensionHandler::extGlBlendEquation(GLenum)':
COpenGLExtensionHandler.h:2403:6: error: 'pGlBlendEquation' was not declared in this scope
  if (pGlBlendEquation)
      ^
make: *** [COpenGLDriver.o] Error 1
builder for ‘/nix/store/0dl96w3ahgpqwxvcy8byjpm3gz8x41rm-irrlicht-1.8-svn-3843.drv’ failed with exit code 2
error: build of ‘/nix/store/0dl96w3ahgpqwxvcy8byjpm3gz8x41rm-irrlicht-1.8-svn-3843.drv’ failed
```

[Relevant bug report on irrlicht's sourceforge page](http://sourceforge.net/p/irrlicht/bugs/429/) 

I'm looking at whether I can fix this myself and provide a PR today :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7152
