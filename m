From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GWorkspace does not run: undefined symbol
Date: Thu, 24 Nov 2016 11:55:07 +0000
Message-ID: <20671.c262759537@nixpkgs.nixlore.dev>
In-Reply-To: <20671@nixpkgs.nixlore.dev>
References: <20671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20671#issuecomment-262759537
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SystemPreferences gives a similar error:

```
$ SystemPreferences 
Error (objc-load):/nix/store/f86p309665myck7mk8171nvhscd5z5f7-gnustep-back-0.25.0/lib/GNUstep/Bundles/libgnustep-back-025.bundle/./libgnustep-back-025: undefined symbol: XmuLookupStandardColormap
2016-11-24 07:52:19.267 .SystemPreferences-wrapped[19772:19772] NSApplication.m:317  Assertion failed in BOOL initialize_gnustep_backend().  Can't load object file from backend at path /nix/store/f86p309665myck7mk8171nvhscd5z5f7-gnustep-back-0.25.0/lib/GNUstep/Bundles/libgnustep-back-025.bundle
/nix/store/dn3mmjagz892zv47b0a163dniqbr4kiw-system_preferences-1.1.0/bin/.SystemPreferences-wrapped: Uncaught exception NSInternalInconsistencyException, reason: NSApplication.m:317  Assertion failed in BOOL initialize_gnustep_backend().  Can't load object file from backend at path /nix/store/f86p309665myck7mk8171nvhscd5z5f7-gnustep-back-0.25.0/lib/GNUstep/Bundles/libgnustep-back-025.bundle
```

I have tried GWorkspace-0.9.4 and I have got the same error.
