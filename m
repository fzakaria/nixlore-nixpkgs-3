From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgdiplus fails to build
Date: Sat, 11 Oct 2014 08:14:39 +0000
Message-ID: <4469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4469
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gifcodec.c: In function 'gdip_load_gif_image':
gifcodec.c:593:2: error: too few arguments to function 'DGifCloseFile'
  DGifCloseFile (gif);
  ^
In file included from gifcodec.c:38:0:
/nix/store/n8miwfk98rr6pkslvxmbp8fdnjbbh574-giflib-5.1.0/include/gif_lib.h:183:9: note: declared here
     int DGifCloseFile(GifFileType \* GifFile, int _ErrorCode);
         ^
gifcodec.c:609:3: error: too few arguments to function 'DGifCloseFile'
   DGifCloseFile (gif);
   ^
In file included from gifcodec.c:38:0:
/nix/store/n8miwfk98rr6pkslvxmbp8fdnjbbh574-giflib-5.1.0/include/gif_lib.h:183:9: note: declared here
     int DGifCloseFile(GifFileType \* GifFile, int *ErrorCode);
         ^
gifcodec.c: In function 'gdip_save_gif_image':
gifcodec.c:953:2: error: too few arguments to function 'EGifCloseFile'
  EGifCloseFile (fp); 
  ^
In file included from gifcodec.c:38:0:
/nix/store/n8miwfk98rr6pkslvxmbp8fdnjbbh574-giflib-5.1.0/include/gif_lib.h:132:5: note: declared here
 int EGifCloseFile(GifFileType *GifFile, int *ErrorCode);
     ^
make[2]: *_\* [gifcodec.lo] Error 1
make[2]: Leaving directory `/tmp/nix-build-libgdiplus-2.10.9.drv-0/libgdiplus-2.10.9/src'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory`/tmp/nix-build-libgdiplus-2.10.9.drv-0/libgdiplus-2.10.9'
make: **\* [all] Error 2
builder for `/nix/store/b49bkbl0w9pffjlp9jw9ib4di0cpw6zq-libgdiplus-2.10.9.drv' failed with exit code 2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4469
