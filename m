From: "squiddle" <squiddle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gcc on OSX El Capitan
Date: Sat, 23 Apr 2016 22:27:24 +0000
Message-ID: <14812.c213847536@nixpkgs.nixlore.dev>
In-Reply-To: <14812@nixpkgs.nixlore.dev>
References: <14812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14812#issuecomment-213847536
X-GitHub-Login: squiddle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have the same error on mavericks (10.9.5) using nix 1.11.2 and nixpkgs 16.09pre81657.9445bb2

``` lang=text
ranlib: file: libgcc.a(_trampoline.o) has no symbols
ranlib: file: libgcc.a(_ctors.o) has no symbols
ranlib: file: libgcc.a(_floatuntisf.o) has no symbols
ranlib: file: libgcc.a(_floatuntidf.o) has no symbols
ranlib: file: libgcc.a(_floatuntixf.o) has no symbols
ranlib: file: libgcc.a(_floatuntitf.o) has no symbols
# @multilib_flags@ is still needed because this may use
# /private/var/folders/7c/h3n12hhx6sn6xd344nbx9rwm0000gn/T/nix-build-gcc-5.3.0.drv-2/build/./gcc/xgcc -B/private/var/folders/7c/h3n12hhx6sn6xd344nbx9rwm0000gn/T/nix-build-gcc-5.3.0.drv-2/build/./gcc/ -F/Applications/Xcode.app/Contents/
Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks    and -O2  -F/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks -DIN_GCC    -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-format -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -pipe -fno-common -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector  d
irectly.
# @multilib_dir@ is not really necessary, but sometimes it has
# more uses than just a directory name.
/nix/store/n3y3b7qm1bjb622wbn9sgmjghbl2lwsm-bash-4.3-p42/bin/bash ../../../gcc-5.3.0/libgcc/../mkinstalldirs .
/private/var/folders/7c/h3n12hhx6sn6xd344nbx9rwm0000gn/T/nix-build-gcc-5.3.0.drv-2/build/./gcc/xgcc -B/private/var/folders/7c/h3n12hhx6sn6xd344nbx9rwm0000gn/T/nix-build-gcc-5.3.0.drv-2/build/./gcc/ -F/Applications/Xcode.app/Contents/De
veloper/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks    -O2  -F/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks -DIN_GCC
    -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-format -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -pipe -fno-common -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector  -dynami
clib -nodefaultlibs -install_name /nix/store/jgsrjxfbri5fljwhp9isi8fvy5dhchy0-gcc-5.3.0/lib/libgcc_s.1.dylib -single_module -o ./libgcc_s.dylib -Wl,-exported_symbols_list,libgcc.map -compatibility_version 1 -current_version 1.0 -F/Appl
ications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks -B./ _muldi3_s.o _negdi2_s.o _lshrdi3_s.o _ashldi3_s.o _ashrdi3_s.o _cmpdi2_s.o _ucmpdi2_s.o _clear_cache_s.o _tra
mpoline_s.o __main_s.o _absvsi2_s.o _absvdi2_s.o _addvsi3_s.o _addvdi3_s.o _subvsi3_s.o _subvdi3_s.o _mulvsi3_s.o _mulvdi3_s.o _negvsi2_s.o _negvdi2_s.o _ctors_s.o _ffssi2_s.o _ffsdi2_s.o _clz_s.o _clzsi2_s.o _clzdi2_s.o _ctzsi2_s.o _c
tzdi2_s.o _popcount_tab_s.o _popcountsi2_s.o _popcountdi2_s.o _paritysi2_s.o _paritydi2_s.o _powisf2_s.o _powidf2_s.o _powixf2_s.o _powitf2_s.o _mulsc3_s.o _muldc3_s.o _mulxc3_s.o _multc3_s.o _divsc3_s.o _divdc3_s.o _divxc3_s.o _divtc3
_s.o _bswapsi2_s.o _bswapdi2_s.o _clrsbsi2_s.o _clrsbdi2_s.o _fixunssfsi_s.o _fixunsdfsi_s.o _fixunsxfsi_s.o _fixsfdi_s.o _fixdfdi_s.o _fixxfdi_s.o _fixunssfdi_s.o _fixunsdfdi_s.o _fixunsxfdi_s.o _floatdisf_s.o _floatdidf_s.o _floatdix
f_s.o _floatundisf_s.o _floatundidf_s.o _floatundixf_s.o _fixsfti_s.o _fixdfti_s.o _fixxfti_s.o _fixtfti_s.o _fixunssfti_s.o _fixunsdfti_s.o _fixunsxfti_s.o _fixunstfti_s.o _floattisf_s.o _floattidf_s.o _floattixf_s.o _floattitf_s.o _f
loatuntisf_s.o _floatuntidf_s.o _floatuntixf_s.o _floatuntitf_s.o _divdi3_s.o _moddi3_s.o _udivdi3_s.o _umoddi3_s.o _udiv_w_sdiv_s.o _udivmoddi4_s.o darwin-64_s.o cpuinfo_s.o sfp-exceptions_s.o addtf3_s.o divtf3_s.o eqtf2_s.o getf2_s.o
 letf2_s.o multf3_s.o negtf2_s.o subtf3_s.o unordtf2_s.o fixtfsi_s.o fixunstfsi_s.o floatsitf_s.o floatunsitf_s.o fixtfdi_s.o fixunstfdi_s.o floatditf_s.o floatunditf_s.o fixtfti_s.o fixunstfti_s.o floattitf_s.o floatuntitf_s.o extends
ftf2_s.o extenddftf2_s.o extendxftf2_s.o trunctfsf2_s.o trunctfdf2_s.o trunctfxf2_s.o enable-execute-stack_s.o unwind-dw2_s.o unwind-dw2-fde-darwin_s.o unwind-sjlj_s.o unwind-c_s.o emutls_s.o libgcc.a -lc
ld: library not found for -lc
collect2: error: ld returned 1 exit status
Makefile:947: recipe for target 'libgcc_s.dylib' failed
make[3]: *** [libgcc_s.dylib] Error 1
make[3]: Leaving directory '/private/var/folders/7c/h3n12hhx6sn6xd344nbx9rwm0000gn/T/nix-build-gcc-5.3.0.drv-2/build/x86_64-apple-darwin13.4.0/libgcc'
Makefile:14829: recipe for target 'all-stage1-target-libgcc' failed
make[2]: *** [all-stage1-target-libgcc] Error 2
```
