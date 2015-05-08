From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add x42-plugins: a collection of LV2 plugins by Robin Gareus
Date: Fri, 08 May 2015 11:27:36 +0000
Message-ID: <7758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7758
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are all Robin Gareus's plugins, including https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/meters_lv2/default.nix
so we might want to get rid of that pkg. idk.

During compilation, a warning pops up, saying some of the plugins are not thread safe.
The makefile suggest:
run   ./static_fft.sh    prior to make
as a workaround. This does:
# !/bin/sh

set -e
curl -L http://www.fftw.org/fftw-3.3.4.tar.gz | tar xz
cd fftw-3.3.4/
CFLAGS="-fvisibility=hidden -fPIC -Wl,--exclude-libs,ALL" \
    ./configure \
    --enable-single --enable-sse --enable-avx --disable-mpi \
    --disable-shared --enable-static
make -j2

But of course that doesn't work in the build env.
I guess we could have a separate static fftw, and use that in all audio plugins, but I'm not sure how best to go about that.
More information: https://github.com/FFTW/fftw3/issues/16

BTW: the current pkg for meters.lv2 also has this issue, afaik.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7758
base-commit: eb98989cf0e8dc86445408bf07abb2dc7552344d
