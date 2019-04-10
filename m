From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 20:52:03 +0000
Message-ID: <59241.c481860646@nixpkgs.nixlore.dev>
In-Reply-To: <59241@nixpkgs.nixlore.dev>
References: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241#issuecomment-481860646
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW when I try on my machine I get a completely different error right off the bat at 0%:
```
In file included from /private/var/folders/cs/l6c6g06x0974_0w5pdg8dps80000gn/T/nix-build-compiler-rt-8.0.0.drv-0/compiler-rt-8.0.0.src/lib/xray/xray_fdr_logging.cc:35:
/private/var/folders/cs/l6c6g06x0974_0w5pdg8dps80000gn/T/nix-build-compiler-rt-8.0.0.drv-0/compiler-rt-8.0.0.src/lib/xray/xray_fdr_controller.h:30:26: error: C++ requires a type specifier for all declarations
  int (*WallClockReader)(clockid_t, struct timespec *) = 0;
                         ^
/private/var/folders/cs/l6c6g06x0974_0w5pdg8dps80000gn/T/nix-build-compiler-rt-8.0.0.drv-0/compiler-rt-8.0.0.src/lib/xray/xray_fdr_controller.h:81:21: error: use of undeclared identifier 'CLOCK_MONOTONIC'
    WallClockReader(CLOCK_MONOTONIC, &TS);
                    ^
/private/var/folders/cs/l6c6g06x0974_0w5pdg8dps80000gn/T/nix-build-compiler-rt-8.0.0.drv-0/compiler-rt-8.0.0.src/lib/xray/xray_fdr_controller.h:242:9: error: cannot initialize a member subobject of type 'int (*)(int, struct timespec *)' with an lvalue of type 'int (*)(clockid_t, timespec *)': type mismatch at 1st parameter ('int' vs 'clockid_t')
        WallClockReader(R),
        ^               ~
/private/var/folders/cs/l6c6g06x0974_0w5pdg8dps80000gn/T/nix-build-compiler-rt-8.0.0.drv-0/compiler-rt-8.0.0.src/lib/xray/xray_fdr_logging.cc:510:9: note: in instantiation of function template specialization '__xray::FDRController<5>::FDRController<int (*)(clockid_t, timespec *)>' requested here
        FDRController<>(TLD.BQ, TLD.Buffer, *TLD.Writer, clock_gettime,
        ^
3 errors generated.
make[2]: *** [lib/xray/CMakeFiles/RTXrayFDR.osx.dir/build.make:76: lib/xray/CMakeFiles/RTXrayFDR.osx.dir/xray_fdr_logging.cc.o] Error 1
```
This is true both with a fairly recent nixpkgs-unstable channel, as well as yesterday's nixpkgs `master`.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(kevin): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/Users/kevin/.nix-defexpr/channels/nixpkgs`
```
