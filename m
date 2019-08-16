From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gmic_krita_qt: 2.3.6 -> 2.6.4
Date: Fri, 16 Aug 2019 23:05:19 +0000
Message-ID: <62270.c522176818@nixpkgs.nixlore.dev>
In-Reply-To: <62270@nixpkgs.nixlore.dev>
References: <62270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62270#issuecomment-522176818
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for playing dead for the last few months.
I currently do not use krita/gmic actively.
Nonetheless I wanted to at least get this PR done.  The issue is; I'm still not sure why it fails.
My best guess, (and it is not a very good one,) is that we are currently building `fftw` with make (cmake is optional) -> the file `FFTW3LibraryDepends.cmake` is missing from `fftw.dev` (it is an include of the fftw cmake file).

```
$ cmake --find-package -DNAME=FFTW3 -DCOMPILER_ID=GNU -DLANGUAGE=C -DMODE=EXIST
CMake Error at /nix/store/lzyz0342shlgingwp9b5hnagljydfxa8-fftw-double-3.3.8-dev/lib/cmake/fftw3/FFTW3Config.cmake:13 (include):
  include could not find load file:

    /nix/store/lzyz0342shlgingwp9b5hnagljydfxa8-fftw-double-3.3.8-dev/lib/cmake/fftw3/FFTW3LibraryDepends.cmake
Call Stack (most recent call first):
  /nix/store/i5s8firmgld1wc8b9fsbq8kivwv51lw2-cmake-3.14.5/share/cmake-3.14/Modules/CMakeFindPackageMode.cmake:183 (find_package)
```

That is just wild speculation though (and it still does not explain why it did work with an earlier version).  I'm completely stumped, as previously stated, if somebody knows their way around cmake I'd be happy about pointers/possible solutions.

@luzpaz  I'd imagine the regular gmic package will have similar issues (haven't tried it though).
