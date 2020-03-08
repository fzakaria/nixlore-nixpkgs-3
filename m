From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build glibc on armv7l
Date: Sun, 08 Mar 2020 02:25:40 +0000
Message-ID: <81972.c596158830@nixpkgs.nixlore.dev>
In-Reply-To: <81972@nixpkgs.nixlore.dev>
References: <81972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81972#issuecomment-596158830
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first bad commit could be any of:
d9b726aef94 jfsutils: fix build with glibc>=2.28
dcd90315724 ppp: fix build with glibc>=2.28
ff135a3243d oathToolkit: fix build with glibc>=2.28
8e7bbb7d4f7 postfix: fix build w/glibc 2.30
be3e7b4f449 libffi: only run tests on musl targets
2d36eac7801 stdenv: rebuild aarch64 bootstrap files with gcc8
9646fafc5d1 expect: remove hack for aarch64 build
2476d6decab expect: fix aarch64 build
2df926d9a65 seasocks: fix build w/glibc-2.30
01ce36f7883 bzip2: fix aarch64 build
e7b6039d0c0 xnbd: fix build w/glibc-2.30
2d5ed2b4b07 glibc: remove outdated patches
8045baf09d0 rr: 5.2.0 -> 5.3.0, fix build w/glibc-2.30
894da51750f diod: fix build w/glibc-2.30
c17058226ae libunistring: disable tests
1200d06f82b distrho: fix build w/glibc-2.30
2aea16c4d6e glibc: depend on libidn2 (and libunistring, transitively)
0c75f513045 stdenv bootstrap: disable dejagnu tests
feb29ae15e7 gcal: fix build w/glibc-2.30
89590eb7bf0 sharutils: fix build with glibc>=2.28
c3c2e672211 drbd: fix build w/glibc-2.30
820a197b5fe gnum4: fix build with glibc>=2.28
ad2fd68cfff xen_4_8: fix build w/glibc-2.30
27534bd6ab8 gnulib: 20190326 -> 20190811
7fea9df0272 mono: fix build w/glibc-2.30
447edaa32fc glibc: 2.27 -> 2.30
c36d8a8338e foundationdb61: fix build w/glibc-2.30
32ea78acd7f spaceFM: fix build w/glibc-2.30
76d90cf1f55 cpython: fetch darwin-libutil.patch to nixpkgs
91b7e73bbcb xen_4_8-{light,slim}: fix build
e80a85a0579 bootstrap-files: bump WIP
eddfcc32b4c Merge branch 'staging' into glibc230

Ignoring 'fix build with glibc' commits

be3e7b4f449 libffi: only run tests on musl targets
2d36eac7801 stdenv: rebuild aarch64 bootstrap files with gcc8
9646fafc5d1 expect: remove hack for aarch64 build
2476d6decab expect: fix aarch64 build
01ce36f7883 bzip2: fix aarch64 build
2d5ed2b4b07 glibc: remove outdated patches
c17058226ae libunistring: disable tests
2aea16c4d6e glibc: depend on libidn2 (and libunistring, transitively)
0c75f513045 stdenv bootstrap: disable dejagnu tests
27534bd6ab8 gnulib: 20190326 -> 20190811
447edaa32fc glibc: 2.27 -> 2.30
76d90cf1f55 cpython: fetch darwin-libutil.patch to nixpkgs
91b7e73bbcb xen_4_8-{light,slim}: fix build
e80a85a0579 bootstrap-files: bump WIP
eddfcc32b4c Merge branch 'staging' into glibc230
