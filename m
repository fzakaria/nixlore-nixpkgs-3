From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clementine fails to build after chromaprint update
Date: Fri, 20 Apr 2018 01:36:46 +0000
Message-ID: <39179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39179
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

`nix-build -A pkgs.clementine`

errors are:
```
[ 59%] Building CXX object src/CMakeFiles/clementine_lib.dir/musicbrainz/chromaprinter.cpp.o
/build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp: In member function 'QString Chromaprinter::CreateFingerprint()':
/build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:146:33: error: invalid conversion from 'void*' to 'const int16_t* {aka const short int*}' [-fpermissive]
   chromaprint_feed(chromaprint, reinterpret_cast<void*>(data.data()),
                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:27:0:
/nix/store/6x9xsd68jksc7c2y710z4wsrjwgd8wsp-chromaprint-1.4.3/include/chromaprint.h:235:21: note:   initializing argument 2 of 'int chromaprint_feed(ChromaprintContext*, const int16_t*, int)'
 CHROMAPRINT_API int chromaprint_feed(ChromaprintContext *ctx, const int16_t *data, int size);
                     ^~~~~~~~~~~~~~~~
/build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:152:58: error: invalid conversion from 'void**' to 'uint32_t** {aka unsigned int**}' [-fpermissive]
   int ret = chromaprint_get_raw_fingerprint(chromaprint, &fprint, &size);
                                                          ^~~~~~~
In file included from /build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:27:0:
/nix/store/6x9xsd68jksc7c2y710z4wsrjwgd8wsp-chromaprint-1.4.3/include/chromaprint.h:273:21: note:   initializing argument 2 of 'int chromaprint_get_raw_fingerprint(ChromaprintContext*, uint32_t**, int*)'
 CHROMAPRINT_API int chromaprint_get_raw_fingerprint(ChromaprintContext *ctx, uint32_t **fingerprint, int *size);
                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:158:62: error: invalid conversion from 'void*' to 'const uint32_t* {aka const unsigned int*}' [-fpermissive]
                                    &encoded, &encoded_size, 1);
                                                              ^
In file included from /build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:27:0:
/nix/store/6x9xsd68jksc7c2y710z4wsrjwgd8wsp-chromaprint-1.4.3/include/chromaprint.h:331:21: note:   initializing argument 1 of 'int chromaprint_encode_fingerprint(const uint32_t*, int, int, char**, int*, int)'
 CHROMAPRINT_API int chromaprint_encode_fingerprint(const uint32_t *fp, int size, int algorithm, char **encoded_fp, int *encoded_size, int base64);
                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:158:36: error: invalid conversion from 'void**' to 'char**' [-fpermissive]
                                    &encoded, &encoded_size, 1);
                                    ^~~~~~~~
In file included from /build/Clementine-1.3.1/src/musicbrainz/chromaprinter.cpp:27:0:
/nix/store/6x9xsd68jksc7c2y710z4wsrjwgd8wsp-chromaprint-1.4.3/include/chromaprint.h:331:21: note:   initializing argument 4 of 'int chromaprint_encode_fingerprint(const uint32_t*, int, int, char**, int*, int)'
 CHROMAPRINT_API int chromaprint_encode_fingerprint(const uint32_t *fp, int size, int algorithm, char **encoded_fp, int *encoded_size, int base64);
                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/clementine_lib.dir/build.make:7352: src/CMakeFiles/clementine_lib.dir/musicbrainz/chromaprinter.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:900: src/CMakeFiles/clementine_lib.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/db0mizl3ifdd03fk6815h8wkn2jl9y43-clementine-free-1.3.1.drv' failed with exit code 2
```
bisected the cause to ca54d507045 `chromaprint: 1.3.2 -> 1.4.3` by @ryantm

## Technical details

`$ nix-shell -I nixpkgs=/home/matt/git/nixos/nixpkgs -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09.git.2e87f65 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39179
