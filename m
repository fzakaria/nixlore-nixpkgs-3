From: "WeeBull" <WeeBull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build gtk+3-3.24.8 on Mac OS X Mojave
Date: Fri, 31 May 2019 18:21:36 +0000
Message-ID: <62323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62323
X-GitHub-Login: WeeBull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to build gtk+3-3.24.8 on Mac OS X Mojave

The build ends with 4 errors all due to the same missing symbol.
```
gdkwindow-quartz.c:2213:25: error: use of undeclared identifier 'NSWindowCollectionBehaviorFullScreenAllowsTiling'; did you mean 'NSWindowCollectionBehaviorFullScreenAuxiliary'?
                        GDK_QUARTZ_ALLOWS_TILING);
                        ^~~~~~~~~~~~~~~~~~~~~~~~
                        NSWindowCollectionBehaviorFullScreenAuxiliary
gdkwindow-quartz.c:2191:34: note: expanded from macro 'GDK_QUARTZ_ALLOWS_TILING'
#define GDK_QUARTZ_ALLOWS_TILING NSWindowCollectionBehaviorFullScreenAllowsTiling
                                 ^
/nix/store/r74pkmkah26ph78kw5wc4bb7sq87jfdh-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:97:5: note: 'NSWindowCollectionBehaviorFullScreenAuxiliary' declared here
    NSWindowCollectionBehaviorFullScreenAuxiliary NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 8      // windows with this collection behavior can be shown with the fullscreen window.
    ^
```
It appears that the version of the AppKit framework in my nix store is from a version of OS X which doesn't include the symbol `NSWindowCollectionBehaviorFullScreenAllowsTiling`, whereas the version in /Library/Developer does.
```
$ diff -U 20 -wb /nix/store/r74pkmkah26ph78kw5wc4bb7sq87jfdh-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSWindow.h /Library/Developer/CommandLineTools/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h

[...]
 typedef NS_OPTIONS(NSUInteger, NSWindowCollectionBehavior) {
     NSWindowCollectionBehaviorDefault = 0,
     NSWindowCollectionBehaviorCanJoinAllSpaces = 1 << 0,
     NSWindowCollectionBehaviorMoveToActiveSpace = 1 << 1,

     /* You may specify at most one of NSWindowCollectionBehaviorManaged, NSWindowCollectionBehaviorTransient, or NSWindowCollectionBehaviorStationary.  If unspecified, the
     NSWindowCollectionBehaviorManaged NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 2,         // participates in spaces, exposé.  Default behavior if windowLevel == NSNormalWindowLev
     NSWindowCollectionBehaviorTransient NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 3,       // floats in spaces, hidden by exposé.  Default behavior if windowLevel != NSNormalWindo
     NSWindowCollectionBehaviorStationary NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 4,      // unaffected by exposé.  Stays visible and stationary, like desktop window

     /* You may specify at most one of NSWindowCollectionBehaviorParticipatesInCycle or NSWindowCollectionBehaviorIgnoresCycle.  If unspecified, the window gets the default
     NSWindowCollectionBehaviorParticipatesInCycle NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 5,     // default behavior if windowLevel == NSNormalWindowLevel
     NSWindowCollectionBehaviorIgnoresCycle NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 6,            // default behavior if windowLevel != NSNormalWindowLevel

-    /* You may specify at most one of NSWindowCollectionBehaviorFullScreenPrimary or NSWindowCollectionBehaviorFullScreenAuxiliary. */
+    /* You may specify at most one of NSWindowCollectionBehaviorFullScreenPrimary, NSWindowCollectionBehaviorFullScreenAuxiliary, or NSWindowCollectionBehaviorFullScreenNon
     NSWindowCollectionBehaviorFullScreenPrimary NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 7,       // the frontmost window with this collection behavior will be the fullscreen win
-    NSWindowCollectionBehaviorFullScreenAuxiliary NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 8      // windows with this collection behavior can be shown with the fullscreen window
+    NSWindowCollectionBehaviorFullScreenAuxiliary NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 8,     // windows with this collection behavior can be shown with the fullscreen window
+    NSWindowCollectionBehaviorFullScreenNone NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 9, // The window can not be made fullscreen when this bit is set
+
+    /*         You may specify at most one of NSWindowCollectionBehaviorFullScreenAllowsTiling or NSWindowCollectionBehaviorFullScreenDisallowsTiling, or an assertion will
+
+     The default behavior is to allow any window to participate in full screen tiling, as long as it meets certain requirements, such as being resizable and not a panel or
+    NSWindowCollectionBehaviorFullScreenAllowsTiling NS_ENUM_AVAILABLE_MAC(10_11) = 1 << 11,       // This window can be a full screen tile window. It does not have to have
+    NSWindowCollectionBehaviorFullScreenDisallowsTiling NS_ENUM_AVAILABLE_MAC(10_11) = 1 << 12      // This window can NOT be made a full screen tile window; it still may b
 } NS_ENUM_AVAILABLE_MAC(10_5);
[...]
```
### Steps to reproduce

`nix-shell -p gtk3`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(pauls): `"nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/Users/pauls/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62323
