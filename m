From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeglut: 3.0.0 -> 3.2.0
Date: Thu, 26 Sep 2019 16:37:29 +0000
Message-ID: <69531.r293855889@nixpkgs.nixlore.dev>
In-Reply-To: <69531@nixpkgs.nixlore.dev>
References: <69531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69531#pullrequestreview-293855889
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dont merge, some regressions:
```
$ realpath ./result-dev
/nix/store/dz2kgq8siqayd6vhn4wgaz5vwca1xi3p-freeglut-3.0.0-dev
$ tree ./result-dev/include/
./result-dev/include/
└── GL
    ├── freeglut_ext.h
    ├── freeglut.h
    ├── freeglut_std.h
    └── glut.h

1 directory, 4 files
$ nix-build -A freeglut.dev
/nix/store/3l885ac590dxw3ffa1a6796crxp4pjip-freeglut-3.2.0-dev
$ tree ./result-dev/include/
./result-dev/include/
└── GL
    ├── freeglut_ext.h
    ├── freeglut.h
    ├── freeglut_std.h
    └── freeglut_ucall.h

1 directory, 4 files
```
anything trying to do `#include <GL/glut.h>` will now fail

but it's included in the source, just need to manually install it? although this should probably be upstreamed
```
[09:39:27] jon@jon-desktop /home/jon/Downloads/freeglut-3.2.0/include/GL
$ ls
freeglut.h  freeglut_ext.h  freeglut_std.h  freeglut_ucall.h  glut.h
```
