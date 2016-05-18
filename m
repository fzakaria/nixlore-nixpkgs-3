From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.1.0 -> 2.1.1
Date: Wed, 18 May 2016 15:44:37 +0000
Message-ID: <15526.c220068817@nixpkgs.nixlore.dev>
In-Reply-To: <15526@nixpkgs.nixlore.dev>
References: <15526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15526#issuecomment-220068817
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to quickly cherry-pick this PR to release-16.03 but ran into the below error when building graphviz as a test. Not sure if I'll have time to follow up.

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jw1hpdxyg92gpiiglfa95wcl0zv6j5ig-expat-2.1.1-dev
find: `/nix/store/jw1hpdxyg92gpiiglfa95wcl0zv6j5ig-expat-2.1.1-dev': No such file or directory
gzipping man pages in /nix/store/jw1hpdxyg92gpiiglfa95wcl0zv6j5ig-expat-2.1.1-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1
shrinking /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1/lib/libexpat.so.1.6.0
shrinking /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1/bin/xmlwf
gzipping man pages in /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1
stripping (with flags -S) in /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1/lib  /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1/bin 
strip:/nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1/lib/pkgconfig/expat.pc: File format not recognized
strip:/nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1/lib/libexpat.la: File format not recognized
patching script interpreter paths in /nix/store/4ng2mfj9fjawpv7p87h5bb2wwccrid9d-expat-2.1.1
builder for ‘/nix/store/x3br1vvk9rk403apapdr5wadz61xp0d9-expat-2.1.1.drv’ failed to produce output path ‘/nix/store/jw1hpdxyg92gpiiglfa95wcl0zv6j5ig-expat-2.1.1-dev’
cannot build derivation ‘/nix/store/xlk0z2j7ljki4gn06dh4ahds83aksqgn-graphviz-2.38.0.drv’: 1 dependencies couldn't be built
```
