From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update to `exiv2` broke `gexiv2`
Date: Mon, 17 Jul 2017 21:26:44 +0000
Message-ID: <27457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27457
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In c2e9f45df2387c4b809793c77639ec209b53efb9 @fpletz updated the `exiv2` library without updating the `gexiv2` library, which leads to build failures

### Steps to reproduce

Try to build `gexiv2` and you'll get failures like:

```
GExiv2 will be built with prefix /nix/store/sjgyvjs5kfy6kbkya9sklcqwklfygq0h-gexiv2-0.10.4 for x86_64-pc-linux-gnu (cross-compiling: no).

Options:
    Introspection:      no
    Python2 binding:    no (introspection disabled)
    Python3 binding:    no (introspection disabled)
    Tests and utils:    no

[q[pbuilding
make flags: SHELL=/nix/store/1vcp949ka9qnyp6dfv4s9pgjda57vk4x-bash-4.4-p12/bin/bash    
  CXX      gexiv2/libgexiv2_la-gexiv2-metadata.lo
In file included from gexiv2/gexiv2-metadata.cpp:13:0:
gexiv2/gexiv2-stream-io.h:42:15: error: conflicting return type specified for 'virtual long int StreamIo::size() const'
  virtual long size () const;
               ^
In file included from /nix/store/znbg3069yfwr48n9yr8ak0s5dbml4gvg-exiv2-0.26-dev/include/exiv2/image.hpp:31:0,
                 from gexiv2/gexiv2-metadata-private.h:14,
                 from gexiv2/gexiv2-metadata.cpp:12:
/nix/store/znbg3069yfwr48n9yr8ak0s5dbml4gvg-exiv2-0.26-dev/include/exiv2/basicio.hpp:225:24: error:   overriding 'virtual size_t Exiv2::BasicIo::size() const'
         virtual size_t size() const = 0;
                        ^
make: *** [Makefile:703: gexiv2/libgexiv2_la-gexiv2-metadata.lo] Error 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27457
