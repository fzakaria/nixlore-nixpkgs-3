From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.0.2 -> 5.1.1
Date: Wed, 06 Nov 2019 14:32:11 +0000
Message-ID: <72120.c550335538@nixpkgs.nixlore.dev>
In-Reply-To: <72120@nixpkgs.nixlore.dev>
References: <72120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72120#issuecomment-550335538
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the log snippets of the failing tests:

Driver/static-stdlib-linux.swift
FAIL: Swift(linux-x86_64) :: Driver/static-stdlib-linux.swift (4531 of 12037)
    ******************** TEST 'Swift(linux-x86_64) :: Driver/static-stdlib-linux.swift' FAILED ********************
    Script:
    --
    : 'RUN: at line 5';   rm -rf "/build/build/buildbot_linux/swift-linux-x86_64/test-linux-x86_64/Driver/Output/static-stdlib-linux.swift.tmp" && mkdir -p "/build/build/buildbot_linux/swift-linux-x86_64/test-linux-x86_64/Driver/Output/static-stdlib-linux.swift.tmp"
    : 'RUN: at line 6';   /build/build/buildbot_linux/swift-linux-x86_64/bin/swiftc -target x86_64-unknown-linux-gnu  -module-cache-path '/build/build/buildbot_linux/swift-linux-x86_64/swift-test-results/x86_64-unknown-linux-gnu/clang-module-cache' -static-stdlib -o /build/build/buildbot_linux/swift-linux-x86_64/test-linux-x86_64/Driver/Output/static-stdlib-linux.swift.tmp/static-stdlib /build/src/swift/test/Driver/static-stdlib-linux.swift
    : 'RUN: at line 7';   /build/build/buildbot_linux/swift-linux-x86_64/test-linux-x86_64/Driver/Output/static-stdlib-linux.swift.tmp/static-stdlib | '/nix/store/jskxc2wfzq6zdar1iix0x218lbp18kn6-python-2.7.16/bin/python' '/build/src/swift/utils/PathSanitizingFileCheck' --sanitize BUILD_DIR='/build/build/buildbot_linux/swift-linux-x86_64' --sanitize SOURCE_DIR='/build/src/swift' --use-filecheck '/build/build/buildbot_linux/llvm-linux-x86_64/bin/FileCheck' /build/src/swift/test/Driver/static-stdlib-linux.swift
    : 'RUN: at line 8';   ldd /build/build/buildbot_linux/swift-linux-x86_64/test-linux-x86_64/Driver/Output/static-stdlib-linux.swift.tmp/static-stdlib | '/nix/store/jskxc2wfzq6zdar1iix0x218lbp18kn6-python-2.7.16/bin/python' '/build/src/swift/utils/PathSanitizingFileCheck' --sanitize BUILD_DIR='/build/build/buildbot_linux/swift-linux-x86_64' --sanitize SOURCE_DIR='/build/src/swift' --use-filecheck '/build/build/buildbot_linux/llvm-linux-x86_64/bin/FileCheck' /build/src/swift/test/Driver/static-stdlib-linux.swift --check-prefix=LDD
    --
    Exit Code: 1

    Command Output (stderr):
    --
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: cannot find -licui18n
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: cannot find -licuuc
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(gload.o): requires unsupported dynamic reloc 11; recompile with -fPIC
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(gstore.o): requires unsupported dynamic reloc 11; recompile with -fPIC
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(gcas.o): requires unsupported dynamic reloc 11; recompile with -fPIC
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(lock.o): requires unsupported dynamic reloc 11; recompile with -fPIC
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(load_16_.o): requires dynamic R_X86_64_32 reloc against 'libat_load_16_i1' which may overflow at runtime; recompile with -fPIC
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(store_16_.o): requires dynamic R_X86_64_32 reloc against 'libat_store_16_i1' which may overflow at runtime; recompile with -fPIC
    /nix/store/jy6zl5dkw5rcjczm1arjqxz95l9d40i7-binutils-2.31.1/bin/ld.gold: error: /nix/store/bhngps8y3sf2hdfkbi16bk2ya3k67rkq-gcc-8.3.0/lib64/gcc/x86_64-unknown-linux-gnu/8.3.0/../../../../lib64/libatomic.a(cas_16_.o): requires dynamic R_X86_64_32 reloc against 'libat_compare_exchange_16_i1' which may overflow at runtime; recompile with -fPIC
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function _swift_stdlib_unicode_strToUpper: error: undefined reference to 'u_strToUpper_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function _swift_stdlib_unicode_strToLower: error: undefined reference to 'u_strToLower_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_ubrk_close: error: undefined reference to 'ubrk_close_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_ubrk_open: error: undefined reference to 'ubrk_open_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_ubrk_preceding: error: undefined reference to 'ubrk_preceding_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_ubrk_following: error: undefined reference to 'ubrk_following_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_ubrk_setText: error: undefined reference to 'ubrk_setText_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_ubrk_setUText: error: undefined reference to 'ubrk_setUText_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_utext_openUTF8: error: undefined reference to 'utext_openUTF8_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_utext_openUChars: error: undefined reference to 'utext_openUChars_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_unorm2_hasBoundaryBefore: error: undefined reference to 'unorm2_hasBoundaryBefore_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_unorm2_getNFCInstance: error: undefined reference to 'unorm2_getNFCInstance_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_unorm2_normalize: error: undefined reference to 'unorm2_normalize_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_unorm2_spanQuickCheckYes: error: undefined reference to 'unorm2_spanQuickCheckYes_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_hasBinaryProperty: error: undefined reference to 'u_hasBinaryProperty_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_charAge: error: undefined reference to 'u_charAge_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_getIntPropertyValue: error: undefined reference to 'u_getIntPropertyValue_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_charName: error: undefined reference to 'u_charName_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_strToLower: error: undefined reference to 'u_strToLower_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_strToTitle: error: undefined reference to 'u_strToTitle_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_strToUpper: error: undefined reference to 'u_strToUpper_64'
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift_static/linux/libswiftCore.a(UnicodeNormalization.cpp.o):UnicodeNormalization.cpp:function __swift_stdlib_u_getNumericValue: error: undefined reference to 'u_getNumericValue_64'
    clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
    <unknown>:0: error: link command failed with exit code 1 (use -v to see invocation)

stdlib/CUUID.swift
FAIL: Swift(linux-x86_64) :: stdlib/CUUID.swift (11332 of 12037)
    ******************** TEST 'Swift(linux-x86_64) :: stdlib/CUUID.swift' FAILED ********************
    Script:
    --
    : 'RUN: at line 1';   rm -rf "/build/build/buildbot_linux/swift-linux-x86_64/validation-test-linux-x86_64/stdlib/Output/CUUID.swift.tmp" && mkdir -p "/build/build/buildbot_linux/swift-linux-x86_64/validation-test-linux-x86_64/stdlib/Output/CUUID.swift.tmp" && /build/build/buildbot_linux/swift-linux-x86_64/bin/swiftc -target x86_64-unknown-linux-gnu  -module-cache-path '/build/build/buildbot_linux/swift-linux-x86_64/swift-test-results/x86_64-unknown-linux-gnu/clang-module-cache' -swift-version 4   -module-cache-path '/build/build/buildbot_linux/swift-linux-x86_64/swift-test-results/x86_64-unknown-linux-gnu/clang-module-cache' /build/src/swift/validation-test/stdlib/CUUID.swift -o /build/build/buildbot_linux/swift-linux-x86_64/validation-test-linux-x86_64/stdlib/Output/CUUID.swift.tmp/a.out -module-name main  && echo /build/build/buildbot_linux/swift-linux-x86_64/validation-test-linux-x86_64/stdlib/Output/CUUID.swift.tmp/a.out &&/nix/store/2gg7a91c98ga07fvyyp2k1bvrds213jr-coreutils-8.31/bin/env DYLD_LIBRARY_PATH='/build/build/buildbot_linux/swift-linux-x86_64/lib/swift/linux/x86_64' LD_LIBRARY_PATH='/build/build/buildbot_linux/swift-linux-x86_64/lib/swift/linux/x86_64' SIMCTL_CHILD_DYLD_LIBRARY_PATH='/build/build/buildbot_linux/swift-linux-x86_64/lib/swift/linux/x86_64'  /build/build/buildbot_linux/swift-linux-x86_64/validation-test-linux-x86_64/stdlib/Output/CUUID.swift.tmp/a.out
    --
    Exit Code: 1

    Command Output (stderr):
    --
    /build/build/buildbot_linux/swift-linux-x86_64/lib/swift/linux/x86_64/glibc.modulemap:447:10: error: header '/nix/store/m48mayi9siabcix556g1pcccsy3g80kn-glibc-2.27-dev/include/uuid/uuid.h' not found
      header "/nix/store/m48mayi9siabcix556g1pcccsy3g80kn-glibc-2.27-dev/include/uuid/uuid.h"
             ^
    /build/src/swift/validation-test/stdlib/CUUID.swift:7:8: error: could not build C module 'CUUID'
    import CUUID
           ^

Python/build_swift.swift
FAIL: Swift(linux-x86_64) :: Python/build_swift.swift (11913 of 12037)
    ******************** TEST 'Swift(linux-x86_64) :: Python/build_swift.swift' FAILED ********************
    Script:
    --
    : 'RUN: at line 10';   /nix/store/jskxc2wfzq6zdar1iix0x218lbp18kn6-python-2.7.16/bin/python -m unittest discover -s /build/src/swift/utils/build_swift/ -t /build/src/swift/utils/
    --
    Exit Code: 1

    Command Output (stderr):
    --
    .......................................................................................................................................................EEEEEEE.EEEEEEEE.EE..................................E..................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
    ======================================================================
    ERROR: test_get_preset_buildbot_linux (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux,foundation=debug (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux,foundation=release (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux,no_test (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux,smoketest (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1404 (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1404,notest (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1510 (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1510,notest (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1604 (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1604,notest (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1610 (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1610,notest (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1804 (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_1804,notest (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_crosscompile_android,tools=RA,stdlib=RD,build (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_buildbot_linux_crosscompile_android,tools=RA,stdlib=RD,build,aarch64 (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ======================================================================
    ERROR: test_get_preset_mixin_linux_installation (build_swift.tests.test_presets.TestPresetParser)
    ----------------------------------------------------------------------
    Traceback (most recent call last):
      File "/build/src/swift/utils/build_swift/tests/test_presets.py", line 144, in test
        preset_parser.get_preset(preset_name, vars=PRESET_DEFAULTS)
      File "/build/src/swift/utils/build_swift/presets.py", line 336, in get_preset
        preset = self._interpolate_preset_vars(preset, vars)
      File "/build/src/swift/utils/build_swift/presets.py", line 313, in _interpolate_preset_vars
        raise InterpolationError(preset.name, name, value, e.args[0])
    InterpolationError: no value found for install_prefix in "%(install_prefix)s"

    ----------------------------------------------------------------------
    Ran 687 tests in 9.050s

    FAILED (errors=18)

I already tried some obvious fixes, but so far have not been successful in making these tests succeed.
