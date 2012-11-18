From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xf86-video-sis broken
Date: Sun, 18 Nov 2012 19:07:16 +0000
Message-ID: <188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the `xf86-video-sis` package is broken due to a relocation of the file `pixman.h` which is now in `${pixman}/include/pixman-1/pixman.h` instead of `${pixman}/include/pixman.h`.

I was able to fix the build by adding the environment variable
```
XORG_CFLAGS="-I${xorgserver}/include/xorg -I${pixman}/include/pixman-1"
```
to the xf86videosis attribute set in `<nixpkgs>/pkgs/servers/x11/xorg/default.nix`, however I feel that this is not really a solution but rather a work-around.

I hope this proves useful in resolving the issue because I'd be very interested in seeing how to fix this the right way.

I tried not only with the versions of `pixman` and `xf86-video-sis` in master but also with `pixman-0.28.0` and `xf86-video-sis-0.10.7`, but the work-around described above still is required.

In case I can help by supplying additional information please let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188
