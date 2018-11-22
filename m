From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add 'newlib' libc as extra libc
Date: Thu, 22 Nov 2018 15:20:26 +0000
Message-ID: <47533.c441060860@nixpkgs.nixlore.dev>
In-Reply-To: <47533@nixpkgs.nixlore.dev>
References: <47533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47533#issuecomment-441060860
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer The removal of `gcc-arm-embedded` package introduced a regression for me.

How can I use this newly packaged `newlib` with hardware floating point support?

I have the following code example:
```nix
# The commit right before your removed gcc-arm-embedded: c327df544ae0875ce71b0a82ae7a650a8e34a268
with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/aa4707fc3449192b961bfd2dfc16b9042df0d7f3.tar.gz") {};
rec {
  # This is a small c file which uses `log` from libm
  file = writeTextFile {
    name = "file.c";
    text = ''
      #include <math.h>
      int _exit(int i){};  # missing symbol during build, this can be ignored.
      int main()
      {
        float v = log(0.f);
        return 0;
      }
    '';
  };

  # my build command ligne, note the -mfloat-abi=hard
  cmd = ''arm-none-eabi-gcc -mfloat-abi=hard ${file} -o file -lm -o $out'';

  # a generic buider
  build = compiler : runCommand "foo" {
    allowSubstitutes = false;
    nativeBuildInputs = [compiler];
  }
  ''arm-none-eabi-gcc -mfloat-abi=hard ${file} -o file -lm -o $out'';

  # that one success
  success = build gcc-arm-embedded;
  # that one fails, with /nix/store/z6pvjan22wqxcg787kyw89jl64dhh2ks-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-ld: error: /build/ccDue1Qh.o uses VFP register arguments, /nix/store/nwf9pkcgjlcympb2yfqwx2svim6w6sa9-foo does not
  failure = build pkgsCross.arm-embedded.buildPackages.gcc;
}
```
Please not the `-mfloat-abi=hard` flag. Apparently, by default, `newlib` is built without hardware floating point support. See https://sourceware.org/newlib/faq.html#q4 which discuss the build flag `--newlib-hw-fp`:

> The `newlib-hw-fp` option causes the library to use a set of math routines that use floating-point algorithms. By default, the newlib library math routines use integer-based algorithms to perform the desired functionality. For a platform that has fast floating-point support, the floating-point algorithms may be faster and smaller.

I'v tried to override `newlib` or `newlibCross` without success with an overlay:
```
 newlibCross = super.newlibCross.overrideAttrs (old : {
    configureFlags = old.configureFlags ++ ["--enable-newlib-hw-fp"];
  });
```
And I've tried to import my cross system using `import <nixpkgs> { crossSystem = { ...; float = "hard" }; }` without success either.

Thank you.
