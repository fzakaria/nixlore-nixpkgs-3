From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Thu, 05 Nov 2015 12:00:15 +0000
Message-ID: <10834.c154040951@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154040951
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's exactly what's puzzling me.
The latest version, OpenBLAS v0.2.15, doesn't have this problem anyway and builds under MacOS X, but I have to check it out and make it manually. Just overriding the derivation (to have a quick fix on my side) ends up with build errors:
```
Undefined symbols for architecture x86_64:
  "_gotoblas_dynamic_init", referenced from:
      _blas_memory_alloc in libopenblas_haswellp-r0.2.15.a(memory.o)
      _gotoblas_init in libopenblas_haswellp-r0.2.15.a(memory.o)
  "_gotoblas_dynamic_quit", referenced from:
      _gotoblas_quit in libopenblas_haswellp-r0.2.15.a(memory.o)
```
I used this code to override:
``` nix
with (import <nixpkgs> {});
lib.overrideDerivation openblas (attrs: {
    name = "openblas-0.2.15";
    src = fetchFromGitHub {
        owner="xianyi";
        repo="OpenBLAS";
        rev="v0.2.15";
        sha256="16f4al6q81dk9icw89nsymjqw4yf63cchll3jbiyv4pcfn7403mw";
    };
})
```
and just tried to `nix-build` it.
