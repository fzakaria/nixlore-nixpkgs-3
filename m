From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 13:26:40 +0000
Message-ID: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`stack` should be a standalone executable with minimal dependencies.  And yet when I create a closure for it it's >1GB.
### Steps to reproduce
``` bash
$ nix-env -f '<nixpkgs>' -iA haskellPackages.stack
...
$ nix-store -qR ~/.nix-profile/bin/stack | wc -l
158
$ nix-store --export $(nix-store -qR ~/.nix-profile/bin/stack) > /tmp/stack.closure
$ du -sch /tmp/stack.closure
1.7G    /tmp/stack.closure
```
I think the only things it should truly need to depend on are the linked dynamic libs:
``` bash
$ ldd /nix/store/kff433s61k9808vwb9m0yl8pmipirvxs-stack-1.0.4.3/bin/stack
        linux-vdso.so.1 =>  (0x00007ffd06d9a000)
        libz.so.1 => /nix/store/ph89iai8wmwg232gwxl75sakb8f33wmx-zlib-1.2.8/lib/libz.so.1 (0x00007fa59d219000)
        libpthread.so.0 => /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libpthread.so.0 (0x00007fa59cffc000)
        libyaml-0.so.2 => /nix/store/vdjn5kp5kgh1fvb3h3jg6zw09ppg38bf-libyaml-0.1.6/lib/libyaml-0.so.2 (0x00007fa59cdde000)
        librt.so.1 => /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/librt.so.1 (0x00007fa59cbd6000)
        libutil.so.1 => /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libutil.so.1 (0x00007fa59c9d3000)
        libdl.so.2 => /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libdl.so.2 (0x00007fa59c7cf000)
        libgmp.so.10 => /nix/store/b7i1r1vfygnjig3xx42v4snrim1mzy7i-gmp-6.1.0/lib/libgmp.so.10 (0x00007fa59c53f000)
        libm.so.6 => /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libm.so.6 (0x00007fa59c23a000)
        libc.so.6 => /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libc.so.6 (0x00007fa59be98000)
        /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007fa59d432000)
```
I don't know enough about how runtime dependence checking is done.  How is it picking up these extra dependencies?
## Technical details
- System: (Ubuntu 14.04.4 LTS)
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre82421.d27848a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15216
