From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Mon, 04 Nov 2019 03:45:48 +0000
Message-ID: <72597.c549217306@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549217306
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the fix? After updating to 

```
20.03pre199897.471869c9185 (Markhor)
```

I get this error in Thunderbird with Enigmail:

> Your GnuPG installation is configured to use the console for pinentry. However, when using Enigmail you need a graphical version of pinentry.

> This is a system setup or configuration error that prevents Enigmail from working properly and cannot be fixed automatically.

> We strongly recommend that you consult our support web site at https://enigmail.net/faq.

I tried this patch:

```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5589,7 +5589,7 @@ in
   pinentry-emacs = (stdenv.lib.getOutput "emacs" pinentry);
   pinentry-gtk2 = (stdenv.lib.getOutput "gtk2" pinentry);
   pinentry-qt = (stdenv.lib.getOutput "qt" pinentry);
-  pinentry-gnome = (stdenv.lib.getOutput "gnome" pinentry);
+  pinentry-gnome = (stdenv.lib.getOutput "gnome3" pinentry);
 
   pinentry_mac = callPackage ../tools/security/pinentry/mac.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
```

And then `gpgconf --kill gpg-agent`. No observable differences.
