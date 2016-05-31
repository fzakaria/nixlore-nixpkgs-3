From: "daniel-j-h" <daniel-j-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: fix build(s)
Date: Tue, 31 May 2016 01:31:42 +0000
Message-ID: <14272.c222574088@nixpkgs.nixlore.dev>
In-Reply-To: <14272@nixpkgs.nixlore.dev>
References: <14272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14272#issuecomment-222574088
X-GitHub-Login: daniel-j-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/14272/files#diff-4a0ddc406a72b6f1899d88d377cb0515R54 breaks the `v8_4_5` package for me in the following way:
```
../src/bignum.cc: In member function 'void v8::internal::Bignum::AssignDecimalString(v8::internal::Vector<const char>)':
../src/bignum.cc:82:6: error: assuming signed overflow does not occur when assuming that (X + c) < X is always false [-Werror=strict-overflow]
 void Bignum::AssignDecimalString(Vector<const char> value) {
      ^
At global scope:
cc1plus: error: unrecognized command line option '-Wno-format-pedantic' [-Werror]
cc1plus: all warnings being treated as errors
tools/gyp/v8_base.target.mk:493: recipe for target '/tmp/nix-build-v8-4.5.107.drv-0/v8-4.5.107-src/out/Release/obj.target/v8_base/src/bignum.o' failed
make: *** [/tmp/nix-build-v8-4.5.107.drv-0/v8-4.5.107-src/out/Release/obj.target/v8_base/src/bignum.o] Error 1
make: *** Waiting for unfinished jobs....
rm _tmp_nix_build_v8_4_5_107_drv_0_v8_4_5_107_src_third_party_icu_icu_gyp_icuuc_target_generate_icuuc_shim_headers.intermediate _tmp_nix_build_v8_4_5_107_drv_0_v8_4_5_107_src_third_party_icu_
icu_gyp_icui18n_target_generate_icui18n_shim_headers.intermediate
make: Leaving directory '/tmp/nix-build-v8-4.5.107.drv-0/v8-4.5.107-src/out'
```
looks like a Clang only flag being passed to gcc's C++ frontend.

My simple `shell.nix`:
```
with import <nixpkgs> {}; {
  devEnv = stdenv.mkDerivation {
    name = "v8embed";
    buildInputs = [ cmake boost v8_4_5 ];
  };
}
```
