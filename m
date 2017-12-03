From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro fails to build
Date: Sun, 03 Dec 2017 13:15:08 +0000
Message-ID: <20390.c348767047@nixpkgs.nixlore.dev>
In-Reply-To: <20390@nixpkgs.nixlore.dev>
References: <20390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20390#issuecomment-348767047
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the problem is the same but amdgpu-pro still doesn't build on current master: 

`glamor_picture.c: In function '_glamor_upload_bits_to_pixmap_texture':
../include/os.h:78:32: error: implicit declaration of function 'reallocarray' [-Werror=implicit-function-declaration]
 #define xallocarray(num, size) reallocarray(NULL, (num), (size))
                                ^
glamor_picture.c:621:26: note: in expansion of macro 'xallocarray'
         converted_bits = xallocarray(h, stride);
                          ^~~~~~~~~~~
glamor_picture.c:621:9: warning: nested extern declaration of 'reallocarray' [-Wnested-externs]
         converted_bits = xallocarray(h, stride);
         ^~~~~~~~~~~~~~
glamor_picture.c:621:24: warning: assignment makes pointer from integer without a cast [-Wint-conversion]
         converted_bits = xallocarray(h, stride);
                        ^
glamor_picture.c: In function 'glamor_upload_sub_pixmap_to_texture':
glamor_picture.c:836:18: warning: assignment makes pointer from integer without a cast [-Wint-conversion]
         sub_bits = xallocarray(h, stride);
                  ^
  CC       glamor_pixmap.lo
cc1: some warnings being treated as errors
make[1]: *** [Makefile:723: glamor_picture.lo] Error 1
make[1]: Leaving directory '/tmp/nix-build-xwayland-1.18.4.drv-0/xorg-server-1.18.4/glamor'
make: *** [Makefile:771: all-recursive] Error 1
builder for ‘/nix/store/1zn4hl5xqz58q9na4krlrdb94gqj1rk4-xwayland-1.18.4.drv’ failed with exit code 2`
