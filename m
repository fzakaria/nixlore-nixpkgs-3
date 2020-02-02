From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: Switch to Python 3
Date: Sun, 02 Feb 2020 09:08:31 +0000
Message-ID: <75877.c581114161@nixpkgs.nixlore.dev>
In-Reply-To: <75877@nixpkgs.nixlore.dev>
References: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877#issuecomment-581114161
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I've fixed this permissions error:

```
Checking for C library z... (cached) yes
Checking for C++ library cppunit... (cached) no
scons: done reading SConscript files.
scons: Building targets ...
scons: *** [/nix/store/lkcib3zdqd1q4n250ny5wl4vpz5z4zl1-nsis-3.05/share/nsis/Stubs/uninst] /nix/store/lkcib3zdqd1q4n250ny5wl4vpz5z4zl1-nsis-3.05/share/nsis/Stubs/uninst: Permission denied
scons: building terminated because of errors.
builder for '/nix/store/563ygbxywfmh3yxpssd2bl2dmzbrk9mp-nsis-3.05.drv' failed with exit code 2
error: build of '/nix/store/563ygbxywfmh3yxpssd2bl2dmzbrk9mp-nsis-3.05.drv' failed
nix-build default.nix -A nsis  21.48s user 2.16s system 99% cpu 23.652 total
```

I've created a [PR](https://github.com/NixOS/nixpkgs/pull/79083) to upgrade to 3.05 and it works in `master`, however on your branch SCons is now complaining that it doesn't know the `install-compiler` even though that's still part of the documentation:

```
Checking for C++ library cppunit... (cached) no
scons: done reading SConscript files.
scons: Building targets ...
scons: *** Do not know how to make File target `install-compiler' (/build/nsis-3.05-src/install-compiler).  Stop.
scons: building terminated because of errors.
```

I'd say we either use Python 2 for this package for now or mark it as broken.
