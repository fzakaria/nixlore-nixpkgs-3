From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Tue, 25 Oct 2016 12:59:13 +0000
Message-ID: <19834.c256027285@nixpkgs.nixlore.dev>
In-Reply-To: <19834@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#issuecomment-256027285
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails miserably with tons of errors that don't seem to stop the compile process... I attach an output [boost160libcxx.out.txt](https://github.com/NixOS/nixpkgs/files/550613/boost160libcxx.out.txt)
 and give an example here:

```
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:317:9: error: no member named 'isless' in the global namespace
using ::isless;
      ~~^ 
```

For testing, I changed `llvmPackages = recurseIntoAttrs llvmPackages_37;` into `llvmPackages = recurseIntoAttrs llvmPackages_38;` into `all-packages.nix`
And created a boost160libcxx package definition:

```
  boost160libcxx = callPackage ../development/libraries/boost/1.60.nix {
       stdenv = libcxxStdenv;
  };
```

Thank you very much for your help... I spent hours on this problem and the only fix that worked was this patch to correctly compile boost with clang and libcxx 3.8 without changing the default.
