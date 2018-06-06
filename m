From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper: skip known-broken sanitizer cases
Date: Wed, 06 Jun 2018 07:57:39 +0000
Message-ID: <41284.c394977350@nixpkgs.nixlore.dev>
In-Reply-To: <41284@nixpkgs.nixlore.dev>
References: <41284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41284#issuecomment-394977350
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have verified that sanitizers did not work on Darwin neither when #39743 was merged in 713d580d12b [1], nor directly before that in ae995625d8e [2]. Therefore it is reasonable to disable sanitizer tests on Darwin for now.

[1] With `tests.cc-wrapper-clang-6` the error is `ld: file not found: /nix/store/2qfdihv2x3m6da4bpv9jpi1qwlnzkns6-clang-wrapper-6.0.0/resource-root/lib/darwin/libclang_rt.asan_osx_dynamic.dylib`. File tree:
```
/nix/store/2qfdihv2x3m6da4bpv9jpi1qwlnzkns6-clang-wrapper-6.0.0/resource-root/lib
└── darwin
    ├── libclang_rt.10.4.a
    ├── libclang_rt.cc_kext.a
    └── libclang_rt.osx.a
```
With `tests.cc-wrapper-gcc`, the error is the the same as in [2].

[2] The error is:
```
/nix/store/3c3vrabg4yy87y4qx8zsy5x2vdg132j5-sanitizers.c:1:10: fatal error: 'sanitizer/asan_interface.h' file not found
#include <sanitizer/asan_interface.h>
```
