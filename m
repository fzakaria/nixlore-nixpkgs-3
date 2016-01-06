From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Wed, 06 Jan 2016 08:21:37 +0000
Message-ID: <11367.c169264735@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-169264735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, an interesting point:

> 3.7.0 was released with an inadvertent change to the signature of the C API function: LLVMBuildLandingPad, which made the C API incompatible with prior releases.  This has been corrected in LLVM 3.7.1.

... but it does _not_ sound related to the errors that you're getting.

I'm currently running nouveau with llvm-3.7.0 and mesa-11.0.8, but I assume that wouldn't trigger the problem anyway. To find if something was fixed in the meantime, you may try these packageOverrides instead of those above:

``` nix
{
    llvm_371 = lib.overrideDerivation
      (llvm_37.override {
        compiler-rt_src = fetchurl {
          url = http://llvm.org/releases/3.7.1/compiler-rt-3.7.1.src.tar.xz;
          sha256 = "10c1mz2q4bdq9bqfgr3dirc6hz1h3sq8573srd5q5lr7m7j6jiwx";
        };
      })
      (args: {
        name = "llvm-3.7.1";
        src = fetchurl {
          url = http://llvm.org/releases/3.7.1/llvm-3.7.1.src.tar.xz;
          sha256 = "1masakdp9g2dan1yrazg7md5am2vacbkb3nahb3dchpc1knr8xxy";
        };
        patches = [];
      });
    mesa_drivers = self.mesaDarwinOr (
      let mo = lib.overrideDerivation
            (self.mesa_noglu.override {
              llvmPackages = self.llvmPackages // { llvm = self.llvm_371; };
            })
            (args: {
              name = "mesa-noglu-11.0.8";
              src = fetchurl {
                url = ftp://ftp.freedesktop.org/pub/mesa/11.0.8/mesa-11.0.8.tar.xz;
                sha256 = "5696e4730518b6805d2ed5def393c4293f425a2c2c01bd5ed4bdd7ad62f7ad75";
              };
            });
      in mo.drivers
      );
}
```
