From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:28:55 +0000
Message-ID: <36377.c370819002@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370819002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=e9a367c5-dda9-4c39-b198-1b52734db14b)

Partial log (click to expand)
```
./src/video/x11/SDL_x11sym.h:171:17: error: conflicting types for '_XData32'
SDL_X11_SYM(int,_XData32,(Display *dpy,register long *data,unsigned len),(dpy,data,len),return)
                ^
/nix/store/w2d2cxxzbnshcv1yjkw74p20cy2nkki6-libX11-1.6.5-dev/include/X11/Xlibint.h:673:12: note: previous declaration is here
extern int _XData32(
           ^
1 error generated.
make: *** [build-deps:1234: build/SDL_x11dyn.lo] Error 1
builder for '/nix/store/0b8q3jh38w06v97m5spb20609lszjafx-SDL-1.2.15.drv' failed with exit code 2
error: build of '/nix/store/0b8q3jh38w06v97m5spb20609lszjafx-SDL-1.2.15.drv' failed
```
