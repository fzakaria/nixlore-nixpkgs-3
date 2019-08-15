From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of iterm2 fails with "ld: unknown option: -isysroot"
Date: Thu, 15 Aug 2019 18:33:25 +0000
Message-ID: <35412.c521748032@nixpkgs.nixlore.dev>
In-Reply-To: <35412@nixpkgs.nixlore.dev>
References: <35412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35412#issuecomment-521748032
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get similar error
```
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:33:58: error: '_delegate' is unavailable
    [[iTermController sharedInstance] setCurrentTerminal:_delegate];
                                                         ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:48:58: error: '_delegate' is unavailable
                                              inTerminal:_delegate
                                                         ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:55:13: error: '_delegate' is unavailable
    return [_delegate tabForSession:session];
            ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:71:58: error: '_delegate' is unavailable
                                              inTerminal:_delegate
                                                         ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:78:13: error: '_delegate' is unavailable
    return [_delegate tabForSession:session];
            ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:84:13: error: '_delegate' is unavailable
    return [_delegate tabs];
            ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:98:14: error: '_delegate' is unavailable
    return [[_delegate tabs] count];
             ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:102:13: error: '_delegate' is unavailable
    return [_delegate tabs][anIndex];
            ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:106:6: error: '_delegate' is unavailable
    [_delegate insertInTabs:replacementTab atIndex:anIndex];
     ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:107:6: error: '_delegate' is unavailable
    [_delegate closeTab:[_delegate tabs][anIndex + 1]];
     ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:107:26: error: '_delegate' is unavailable
    [_delegate closeTab:[_delegate tabs][anIndex + 1]];
                         ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:111:6: error: '_delegate' is unavailable
    [_delegate insertTab:tab atIndex:anIndex];
     ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:115:22: error: '_delegate' is unavailable
    NSArray *tabs = [_delegate tabs];
                     ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:116:6: error: '_delegate' is unavailable
    [_delegate closeTab:tabs[anIndex]];
     ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:121:13: error: '_delegate' is unavailable
    return [_delegate currentTab];
            ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/PTYWindow+Scripting.m:125:13: error: '_delegate' is unavailable
    return [_delegate currentSession];
            ^
In module 'AppKit' imported from /var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-iterm2-3.0.14.drv-0/source/sources/ProfileTableView.h:8:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:189:26: note: declaration uses __weak, but ARC is disabled
    __weak id            _delegate APPKIT_IVAR;
                         ^
16 errors generated.
```
