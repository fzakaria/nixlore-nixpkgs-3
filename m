From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of iterm2 fails with "ld: unknown option: -isysroot"
Date: Thu, 30 May 2019 11:17:50 +0000
Message-ID: <35412.c497296342@nixpkgs.nixlore.dev>
In-Reply-To: <35412@nixpkgs.nixlore.dev>
References: <35412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35412#issuecomment-497296342
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it fails with a different error:
```
CompileC build/iTerm2.build/Deployment/iTerm2Shared.build/Objects-normal/x86_64/PTYWindow.o sources/PTYWindow.m normal x86_64 objective-c com.apple.compilers.llvm.clang.1_0.compiler
    cd /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source
    export LANG=en_US.US-ASCII
    /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang -x objective-c -arch x86_64 -fmessage-length=0 -fdiagnostics-show-note-include-stack -fmacro-backtrace-limit=0 -std=gnu99 -fmodules -fmodules-prune-interval=86400 -fmodules-prune-after=345600 -fbuild-session-file=/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/C/org.llvm.clang/ModuleCache/Session.modulevalidation -fmodules-validate-once-per-build-session -Wnon-modular-include-in-framework-module -Werror=non-modular-include-in-framework-module -Wno-trigraphs -fpascal-strings -Os -Wno-missing-field-initializers -Wno-missing-prototypes -Werror=return-type -Wno-implicit-atomic-properties -Werror=deprecated-objc-isa-usage -Werror=objc-root-class -Wno-arc-repeated-use-of-weak -Wduplicate-method-match -Wno-missing-braces -Wparentheses -Wswitch -Wunused-function -Wno-unused-label -Wno-unused-parameter -Wunused-variable -Wunused-value -Wempty-body -Wuninitialized -Wconditional-uninitialized -Wno-unknown-pragmas -Wno-shadow -Wno-four-char-constants -Wno-conversion -Wconstant-conversion -Wint-conversion -Wbool-conversion -Wenum-conversion -Wno-float-conversion -Wno-non-literal-null-conversion -Wno-objc-literal-conversion -Wno-shorten-64-to-32 -Wpointer-sign -Wno-newline-eof -Wno-selector -Wno-strict-selector-match -Wundeclared-selector -Wno-deprecated-implementations -DNS_BLOCK_ASSERTIONS=1 -isysroot /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk -fasm-blocks -fstrict-aliasing -Wprotocol -Wdeprecated-declarations -mmacosx-version-min=10.8 -g -Wno-sign-conversion -Wno-infinite-recursion -Wno-comma -Wno-block-capture-autoreleasing -Wno-strict-prototypes -iquote /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/iTerm2Shared-generated-files.hmap -I/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/iTerm2Shared-own-target-headers.hmap -I/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/iTerm2Shared-all-target-headers.hmap -iquote /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/iTerm2Shared-project-headers.hmap -I/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/Deployment/include -I/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/DerivedSources/x86_64 -I/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/DerivedSources -Wall -F/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/Deployment -F/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source -F/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/ColorPicker -F/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/ThirdParty -include /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/SharedPrecompiledHeaders/iTerm2-cauyqklpsqkfbgaxhoswxydlxwbf/iTerm2.pch -MMD -MT dependencies -MF /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/Objects-normal/x86_64/PTYWindow.d --serialize-diagnostics /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/Objects-normal/x86_64/PTYWindow.dia -c /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow.m -o /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/build/iTerm2.build/Deployment/iTerm2Shared.build/Objects-normal/x86_64/PTYWindow.o
/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow.m:114:18: error: '_delegate' is unavailable
        return ![_delegate anyFullScreen];
                 ^
In module 'AppKit' imported from /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:196:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate;
                         ^
/var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow.m:121:10: error: '_delegate' is unavailable
    if ([_delegate anyFullScreen]) {
         ^
In module 'AppKit' imported from /var/folders/wm/2rdmshp12cd574j22psq7lm00000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:196:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate;
                         ^
2 errors generated.
```
