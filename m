From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Fri, 05 Feb 2016 23:46:07 +0000
Message-ID: <12759.c180626095@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-180626095
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm maybe those weren't the correct output files. Maybe these:

```
andy@nixos:~/dev/tetris$ ls -alh /nix/store/z8biwcdy7vsdkchx7lhgiq5x65lw8fxw-mesa-noglu-11.0.8-osmesa/lib/
total 23M
dr-xr-xr-x 3 root nixbld 4.0K Dec 31  1969 .
dr-xr-xr-x 3 root nixbld 4.0K Dec 31  1969 ..
-r-xr-xr-x 1 root nixbld 1.8K Dec 31  1969 libOSMesa.la
lrwxrwxrwx 1 root nixbld   18 Dec 31  1969 libOSMesa.so -> libOSMesa.so.8.0.0
lrwxrwxrwx 1 root nixbld   18 Dec 31  1969 libOSMesa.so.8 -> libOSMesa.so.8.0.0
-r-xr-xr-x 1 root nixbld  23M Dec 31  1969 libOSMesa.so.8.0.0
dr-xr-xr-x 2 root nixbld 4.0K Dec 31  1969 pkgconfig
andy@nixos:~/dev/tetris$ ls -ahl /nix/store/52vyzybqy29z6bjaabbkc43cbdlvs987-mesa-noglu-11.0.8-drivers/lib/
total 161M
dr-xr-xr-x 5 root nixbld 4.0K Dec 31  1969 .
dr-xr-xr-x 3 root nixbld 4.0K Dec 31  1969 ..
dr-xr-xr-x 2 root nixbld 4.0K Dec 31  1969 d3d
dr-xr-xr-x 2 root nixbld 4.0K Dec 31  1969 dri
lrwxrwxrwx 1 root nixbld   25 Dec 31  1969 libvdpau_nouveau.so -> libvdpau_nouveau.so.1.0.0
lrwxrwxrwx 1 root nixbld   25 Dec 31  1969 libvdpau_nouveau.so.1 -> libvdpau_nouveau.so.1.0.0
lrwxrwxrwx 1 root nixbld   25 Dec 31  1969 libvdpau_nouveau.so.1.0 -> libvdpau_nouveau.so.1.0.0
-r-xr-xr-x 1 root nixbld  25M Dec 31  1969 libvdpau_nouveau.so.1.0.0
lrwxrwxrwx 1 root nixbld   22 Dec 31  1969 libvdpau_r300.so -> libvdpau_r300.so.1.0.0
lrwxrwxrwx 1 root nixbld   22 Dec 31  1969 libvdpau_r300.so.1 -> libvdpau_r300.so.1.0.0
lrwxrwxrwx 1 root nixbld   22 Dec 31  1969 libvdpau_r300.so.1.0 -> libvdpau_r300.so.1.0.0
-r-xr-xr-x 1 root nixbld  25M Dec 31  1969 libvdpau_r300.so.1.0.0
lrwxrwxrwx 1 root nixbld   22 Dec 31  1969 libvdpau_r600.so -> libvdpau_r600.so.1.0.0
lrwxrwxrwx 1 root nixbld   22 Dec 31  1969 libvdpau_r600.so.1 -> libvdpau_r600.so.1.0.0
lrwxrwxrwx 1 root nixbld   22 Dec 31  1969 libvdpau_r600.so.1.0 -> libvdpau_r600.so.1.0.0
-r-xr-xr-x 1 root nixbld  25M Dec 31  1969 libvdpau_r600.so.1.0.0
lrwxrwxrwx 1 root nixbld   26 Dec 31  1969 libvdpau_radeonsi.so -> libvdpau_radeonsi.so.1.0.0
lrwxrwxrwx 1 root nixbld   26 Dec 31  1969 libvdpau_radeonsi.so.1 -> libvdpau_radeonsi.so.1.0.0
lrwxrwxrwx 1 root nixbld   26 Dec 31  1969 libvdpau_radeonsi.so.1.0 -> libvdpau_radeonsi.so.1.0.0
-r-xr-xr-x 1 root nixbld  25M Dec 31  1969 libvdpau_radeonsi.so.1.0.0
-r-xr-xr-x 1 root nixbld 2.3K Dec 31  1969 libxatracker.la
lrwxrwxrwx 1 root nixbld   21 Dec 31  1969 libxatracker.so -> libxatracker.so.2.2.0
lrwxrwxrwx 1 root nixbld   21 Dec 31  1969 libxatracker.so.2 -> libxatracker.so.2.2.0
-r-xr-xr-x 1 root nixbld  22M Dec 31  1969 libxatracker.so.2.2.0
lrwxrwxrwx 1 root nixbld   23 Dec 31  1969 libXvMCnouveau.so -> libXvMCnouveau.so.1.0.0
lrwxrwxrwx 1 root nixbld   23 Dec 31  1969 libXvMCnouveau.so.1 -> libXvMCnouveau.so.1.0.0
lrwxrwxrwx 1 root nixbld   23 Dec 31  1969 libXvMCnouveau.so.1.0 -> libXvMCnouveau.so.1.0.0
-r-xr-xr-x 1 root nixbld  22M Dec 31  1969 libXvMCnouveau.so.1.0.0
lrwxrwxrwx 1 root nixbld   20 Dec 31  1969 libXvMCr600.so -> libXvMCr600.so.1.0.0
lrwxrwxrwx 1 root nixbld   20 Dec 31  1969 libXvMCr600.so.1 -> libXvMCr600.so.1.0.0
lrwxrwxrwx 1 root nixbld   20 Dec 31  1969 libXvMCr600.so.1.0 -> libXvMCr600.so.1.0.0
-r-xr-xr-x 1 root nixbld  22M Dec 31  1969 libXvMCr600.so.1.0.0
dr-xr-xr-x 2 root nixbld 4.0K Dec 31  1969 pkgconfig
```
