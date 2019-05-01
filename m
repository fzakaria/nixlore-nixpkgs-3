From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building nixops fails because musl.patch 404
Date: Wed, 01 May 2019 16:53:53 +0000
Message-ID: <60654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60654
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I execute nix-shell with substitute = false my build fails with

```
trying https://raw.githubusercontent.com/voidlinux/void-packages/a0ece13ad7ab2aae760e09e41e0459bd999a3695/srcpkgs/thin-provisioning-tools/patches/musl.patch
configuring
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/1y5xd5g6kpwc5jb1438acb4mavp6jakb-pytest-forked-1.0.2.tar.gz.drv'...
setting SOURCE_DATE_EPOCH to timestamp 1271103954 of file db-4.8.30/docs/java/overview-summary.html
patching sources
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
source root is pcre2-10.32
checking for suffix of executables...
checking for a BSD-compatible install... /nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/install -c
applying patch /nix/store/3kkyq3h4wrrm3hw16r9rircql16pmzal-clang-4.8.patch
patching file dbinc/atomic.h
patching file mp/mp_fget.c
patching file mp/mp_mvcc.c
patching file mp/mp_region.c
patching file mutex/mut_method.c
patching file mutex/mut_tas.c
applying patch /nix/store/wbgiyhlnih7pl2d67700940cwf6qp5i8-CVE-2017-10140-4.8-cwd-db_config.patch
checking whether build environment is sane... yes
checking for style of include used by make... GNU
patching file env/env_open.c
Hunk #1 succeeded at 374 (offset -99 lines).
checking for gcc... gcc
configure flags: --disable-static --prefix=/nix/store/5azshgpkc1y3cpgvr114ikpi2nkyp11c-icu4c-59.1 --bindir=/nix/store/5qzg6n00jn7v5dvw13n9ilz9hmpncfz8-icu4c-59.1-dev/bin --sbindir=/nix/store/5qzg6n00jn7v5dvw13n9ilz9hmpncfz8-icu4c-59.1-dev/sbin --includedir=/nix/store/5qzg6n00jn7v5dvw13n9ilz9hmpncfz8-icu4c-59.1-dev/include --oldincludedir=/nix/store/5qzg6n00jn7v5dvw13n9ilz9hmpncfz8-icu4c-59.1-dev/include --mandir=/nix/store/5qzg6n00jn7v5dvw13n9ilz9hmpncfz8-icu4c-59.1-dev/share/man --infodir=/nix/store/5qzg6n00jn7v5dvw13n9ilz9hmpncfz8-icu4c-59.1-dev/share/info --docdir=/nix/store/5azshgpkc1y3cpgvr114ikpi2nkyp11c-icu4c-59.1/share/doc/icu4c --libdir=/nix/store/5azshgpkc1y3cpgvr114ikpi2nkyp11c-icu4c-59.1/lib --libexecdir=/nix/store/5azshgpkc1y3cpgvr114ikpi2nkyp11c-icu4c-59.1/libexec --localedir=/nix/store/5azshgpkc1y3cpgvr114ikpi2nkyp11c-icu4c-59.1/share/locale --disable-debug
setting SOURCE_DATE_EPOCH to timestamp 1536675382 of file pcre2-10.32/src/config.h.generic
Check for off_t
configuring
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
patching sources
checking for gcc... gcc
checking for suffix of object files... o
checking for a thread-safe mkdir -p... /nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/mkdir -p
checking for gawk... gawk
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
configuring
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download musl.patch from any mirror
Checking if your kit is complete...
Looks good
builder for '/nix/store/ixlgbd5nm31h4ksg2p2z6h5fy85hh5jp-musl.patch.drv' failed with exit code 1
building '/nix/store/fysn7w8sm3g39df4q46frq48vdpfkc48-scandir-1.7.tar.gz.drv'...
building '/nix/store/zc7lfwlh3vsbxlwf4acxiykir6nacfn2-sharutils-4.15.2.tar.xz.drv'...
cannot build derivation '/nix/store/3rsf9f32j7hxlzvw2gzlqcq1h58zv754-thin-provisioning-tools-0.7.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yc7bnydaa670288yyg727h7ni57xsqld-lvm2-2.03.01.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7qmihificixwcaw2cwr8wy3pggshwqgx-libvirt-4.10.0.drv': 1 dependencies couldn't be built
building '/nix/store/d5nlv44vd8j6p96869f9xvl0ckvzqy3n-tcl8.6.6-src.tar.gz.drv'...
building '/nix/store/14j2k2s4l49dvnw68dkr6brgxammpn2q-vcversioner-2.16.0.0.tar.gz.drv'...
cannot build derivation '/nix/store/gf0l92gf59v5d4vkk81p730ha6sglqf7-python2.7-libvirt-4.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/if1j6ianby86bypp63qkd216pgyprpj2-nixops-1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/if1j6ianby86bypp63qkd216pgyprpj2-nixops-1.7.drv', '/nix/store/n8rj7a2gxfvs3r89h7g42s256819admv-bash-interactive-4.4-p23.drv' failed
```
I suspect this is because https://raw.githubusercontent.com/voidlinux/void-packages/a0ece13ad7ab2aae760e09e41e0459bd999a3695/srcpkgs/thin-provisioning-tools/patches/musl.patch produces a 404 because. It should be https://raw.githubusercontent.com/void-linux/void-packages/a0ece13ad7ab2aae760e09e41e0459bd999a3695/srcpkgs/thin-provisioning-tools/patches/musl.patch in https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/tools/misc/thin-provisioning-tools/default.nix. 

### Steps to reproduce
1. Clone nix-bitcoin repo @ `https://github.com/fort-nix/nix-bitcoin.git`
2. Add `substitute = false` to your `nix.conf` 
3. Run nix-shell to build from source

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-9-amd64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-19.09pre177683.5d09420337f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Occured during testing of https://github.com/fort-nix/nix-bitcoin/pull/48

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60654
