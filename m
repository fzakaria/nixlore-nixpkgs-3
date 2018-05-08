From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Tue, 08 May 2018 20:45:26 +0000
Message-ID: <40149.c387536782@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-387536782
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually didn't go through.
```
[2375/16039] CXX obj/sandbox/mac/sandbox/bootstrap_sandbox.o
clang-5.0: warning: no such sysroot directory: '../../3rdparty/chromium/build/config/mac/10.10.0' [-Wmissing-sysroot]
[2376/16039] CXX obj/sandbox/mac/sandbox/mach_message_server.o
FAILED: obj/sandbox/mac/sandbox/mach_message_server.o
../../../../../../../nix/store/8b0gj3bmcy5bh1zcnhn0146199b3m5kb-clang-wrapper-5.0.1/bin/clang++ -MMD -MF obj/sandbox/mac/sandbox/mach_message_server.o.d -DSANDBOX_IMPLEMENTATION -DV8_DEPRECATION_WARNINGS -DNO_TCMALLOC -DDISABLE_NACL -DFULL_SAFE_BROWSING -DSAFE_BROWSING_CSD -DSAFE_BROWSING_DB_LOCAL -DCHROMIUM_BUILD -DFIELDTRIAL_TESTING_ENABLED -DTOOLKIT_QT -DCR_CLANG_REVISION=\"307486-1\" -DCR_XCODE_VERSION=9.1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORE=0 -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -Igen -I../../3rdparty/chromium -fno-strict-aliasing -fstack-protector -Wno-builtin-macro-redefined -D__DATE__= -D__TIME__= -D__TIMESTAMP__= -Wno-unknown-attributes -Wno-unknown-warning-option -fcolor-diagnostics -arch x86_64 -Wall -Wextra -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wunguarded-availability -Wno-missing-field-initializers -Wno-unused-parameter -Wno-c++11-narrowing -Wno-covered-switch-default -Wno-unneeded-internal-declaration -Wno-inconsistent-missing-override -Wno-undefined-var-template -Wno-nonportable-include-path -Wno-address-of-packed-member -Wno-unused-lambda-capture -Wno-user-defined-warnings -O2 -fno-omit-frame-pointer -g0 -isysroot ../../3rdparty/chromium/build/config/mac/10.10.0 -mmacosx-version-min=10.10 -fvisibility=hidden -Wheader-hygiene -Wstring-conversion -Wtautological-overlap-compare -Wno-parentheses-equality -Wno-tautological-compare -Wno-undefined-bool-conversion -Wno-tautological-undefined-compare -std=c++11 -stdlib=libc++ -fno-rtti -fno-exceptions -fvisibility-inlines-hidden -c ../../3rdparty/chromium/sandbox/mac/mach_message_server.cc -o obj/sandbox/mac/sandbox/mach_message_server.o
clang-5.0: warning: no such sysroot directory: '../../3rdparty/chromium/build/config/mac/10.10.0' [-Wmissing-sysroot]
../../3rdparty/chromium/sandbox/mac/mach_message_server.cc:91:22: error: use of undeclared identifier 'audit_token_to_pid'
  pid_t sender_pid = audit_token_to_pid(trailer->msgh_audit);
                     ^
1 error generated.
ninja: build stopped: subcommand failed.
```
