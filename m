From: "tgass" <tgass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build ios-deploy on macos 10.14
Date: Thu, 25 Jul 2019 19:12:55 +0000
Message-ID: <65387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65387
X-GitHub-Login: tgass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -v -i -A nixpkgs.nodePackages.ios-deploy` doesn't install ios-deploy successfully.

    CompileC /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/Objects-normal/x86_64/libios_deploy.o /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/src/ios-deploy-lib/libios_deploy.m normal x86_64 objective-c com.apple.compilers.llvm.clang.1_0.compiler (in target: ios-deploy-lib)
    cd /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy
    export LANG=en_US.US-ASCII
    clang -x objective-c -arch x86_64 -fmessage-length=0 -fdiagnostics-show-note-include-stack -fmacro-backtrace-limit=0 -std=gnu99 -fobjc-arc -fmodules -fmodules-prune-interval=86400 -fmodules-prune-after=345600 -fbuild-session-file=/var/folders/8m/b09mcrs1275dvkqb2mck9jnr0000gn/C/org.llvm.clang/ModuleCache.noindex/Session.modulevalidation -fmodules-validate-once-per-build-session -Wnon-modular-include-in-framework-module -Werror=non-modular-include-in-framework-module -Wno-trigraphs -fpascal-strings -Os -fno-common -Wno-missing-field-initializers -Wno-missing-prototypes -Werror=return-type -Wunreachable-code -Wno-implicit-atomic-properties -Werror=deprecated-objc-isa-usage -Wno-objc-interface-ivars -Werror=objc-root-class -Wno-arc-repeated-use-of-weak -Wimplicit-retain-self -Wduplicate-method-match -Wno-missing-braces -Wparentheses -Wswitch -Wunused-function -Wno-unused-label -Wno-unused-parameter -Wunused-variable -Wunused-value -Wempty-body -Wuninitialized -Wconditional-uninitialized -Wno-unknown-pragmas -Wno-shadow -Wno-four-char-constants -Wno-conversion -Wconstant-conversion -Wint-conversion -Wbool-conversion -Wenum-conversion -Wno-float-conversion -Wnon-literal-null-conversion -Wobjc-literal-conversion -Wshorten-64-to-32 -Wpointer-sign -Wno-newline-eof -Wno-selector -Wno-strict-selector-match -Wundeclared-selector -Wdeprecated-implementations -DNS_BLOCK_ASSERTIONS=1 -DOBJC_OLD_DISPATCH_PROTOTYPES=0 -isysroot /Applications/Xcode-10.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk -fasm-blocks -fstrict-aliasing -Wprotocol -Wdeprecated-declarations -mmacosx-version-min=10.11 -g -Wno-sign-conversion -Winfinite-recursion -Wcomma -Wblock-capture-autoreleasing -Wstrict-prototypes -Wno-semicolon-before-method-body -iquote /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/ios-deploy-generated-files.hmap -I/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/ios-deploy-own-target-headers.hmap -I/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/ios-deploy-all-target-headers.hmap -iquote /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/ios-deploy-project-headers.hmap -I/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/Release/include -I/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/DerivedSources/x86_64 -I/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/DerivedSources -F/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/Release -F/nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/_Frameworks -fno-objc-arc -MMD -MT dependencies -MF /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/Objects-normal/x86_64/libios_deploy.d --serialize-diagnostics /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/Objects-normal/x86_64/libios_deploy.dia -c /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/src/ios-deploy-lib/libios_deploy.m -o /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/build/ios-deploy.build/Release/ios-deploy-lib.build/Objects-normal/x86_64/libios_deploy.o
    In file included from /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/src/ios-deploy-lib/libios_deploy.m:1:
    /nix/store/j0jmpi7szbsvg4whckllzyy1j2ysjnb2-node_ios-deploy-1.9.4/lib/node_modules/ios-deploy/src/ios-deploy-lib/libios_deploy.h:1:9: fatal error: 'Foundation/Foundation.h' file not found
    #import <Foundation/Foundation.h>
            ^~~~~~~~~~~~~~~~~~~~~~~~~
    1 error generated.

    ** BUILD FAILED **

I get this error in the context of trying to update iosSDK for reflex-platform where I found @matthewbauer branch. I'm guessing that the issue is not related to reflex-platform or deploy-ios itself but to the relation of macos 10.14 and nixos. Happy for guidance on this issue!

Thank you for looking into this!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65387
