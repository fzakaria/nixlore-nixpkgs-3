From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unable to compile/link on darwin
Date: Fri, 22 Aug 2014 21:02:54 +0000
Message-ID: <3592.c53120081@nixpkgs.nixlore.dev>
In-Reply-To: <3592@nixpkgs.nixlore.dev>
References: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592#issuecomment-53120081
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that all of the below is general information about OS X build environments; I haven't tried to run nix on a Mac, yet.

Ah, so - the SDK directory is supposed to be used as if it were the root directory.  In other words, /usr/lib/system should be ignored and $SDKROOT/usr/lib/system should be used in its place, when building against an SDK rather than against the current system.  (Really, that should be always, because users can have installed unwanted modifications...)

Well, actually, it's a bit more complicated.  There are a few such "use as root" directories, which are supposed to be layered atop each other (I'm not sure how conflicts are resolved, or whether there are any).  The virtual root filesystem notionally starts with / being empty except for /Developer, which is mapped from /Applications/Xcode.app/Contents/Developer.  Or, you know, from wherever Xcode is located, because there are allowed to be multiple versions of it with different names and so on.  At any rate, /usr/bin/xcode-select --print-path will output whichever directory the user has chosen for this purpose - it gives the full path with Contents/Developer at the end of it, not just the path to the .app.

Then, within the Developer directory, you will find Platforms/MacOSX.platform (you'll also find some iOS-related ones, if you have an active subscription to those and have downloaded them, but they are irrelevant here).  Layer this atop the virtual root.  Notice how this works:  If you were trying to find it from within the layered virtual root, it would appear to be at /Developer/Platforms, which is a nice uniform location even though the chain of things that provide it is complicated.

Now, within the platform directory, you will find Developer/SDKs, containing such subdirectories as MacOSX10.8.sdk and MacOSX10.9.sdk.  Choose one and layer it on, too.  Again, from within the virtual root, this would appear to always be at /Developer/SDKs even though the chain to get there in the physical filesystem is annoyingly long.

Separately from the platform and sdk part of this, you also want to layer on a toolchain.  Yes, there are symlinks to clang and so on in the systemwide /usr/bin, but, as mentioned, you're really supposed to ignore those for build processes.  The outermost Developer directory also contains Toolchains/XcodeDefault.xctoolchain.  Layer it on and you'll have /usr/bin/clang, and so forth, in your virtual root.

This should be most of what you need.  There's environment variables which clang expects, and that sort of thing...  But yeah.
