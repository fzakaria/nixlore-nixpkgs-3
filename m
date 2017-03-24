From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Fri, 24 Mar 2017 18:49:35 +0000
Message-ID: <24237.c289112627@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-289112627
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I took away the sdk and just added CoreServices. That didn't work because it isn't looking at subframeworks, but when I added manually the subframework Framework path to `NIX_CFLAGS_COMPILE` that fixed it. I had to do that also for ApplicationServices, and now its compiling.
Now I have a different linker issue where it can't find some symbols:
```
Undefined symbols for architecture x86_64:
  "_OBJC_CLASS_$_NSArray", referenced from:
      objc-class-ref in AppDelegate.mm.o
      objc-class-ref in GwtCallbacks.mm.o
      objc-class-ref in Options.mm.o
      objc-class-ref in SecondaryWindowController.mm.o
      objc-class-ref in WebViewController.mm.o
  "_OBJC_CLASS_$_NSData", referenced from:
      objc-class-ref in Utils.mm.o
  "_OBJC_CLASS_$_NSDictionary", referenced from:
      objc-class-ref in DockTileView.mm.o
      objc-class-ref in GwtCallbacks.mm.o
      objc-class-ref in MainFrameMenu.mm.o
      objc-class-ref in Options.mm.o
  "_OBJC_CLASS_$_NSException", referenced from:
      objc-class-ref in WebViewController.mm.o
  "_OBJC_CLASS_$_NSLocale", referenced from:
      objc-class-ref in Utils.mm.o
  "_OBJC_CLASS_$_NSMutableArray", referenced from:
      objc-class-ref in MainFrameMenu.mm.o
      objc-class-ref in Options.mm.o
  "_OBJC_CLASS_$_NSMutableDictionary", referenced from:
      objc-class-ref in WebViewController.mm.o
  "_OBJC_CLASS_$_NSTimer", referenced from:
      objc-class-ref in AppDelegate.mm.o
  "_OBJC_CLASS_$_NSURL", referenced from:
      objc-class-ref in GwtCallbacks.mm.o
      objc-class-ref in SessionLauncher.mm.o
      objc-class-ref in WebViewController.mm.o
  "_OBJC_CLASS_$_NSUserDefaults", referenced from:
      objc-class-ref in Options.mm.o
      objc-class-ref in Utils.mm.o
  "_OBJC_EHTYPE_$_NSException", referenced from:
      GCC_except_table6 in GwtCallbacks.mm.o
      GCC_except_table9 in GwtCallbacks.mm.o
      GCC_except_table46 in WebViewController.mm.o
ld: symbol(s) not found for architecture x86_64
```
Not sure if this is related.
