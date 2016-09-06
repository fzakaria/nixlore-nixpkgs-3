From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix on darwin
Date: Tue, 06 Sep 2016 05:10:24 +0000
Message-ID: <17973.c244851208@nixpkgs.nixlore.dev>
In-Reply-To: <17973@nixpkgs.nixlore.dev>
References: <17973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17973#issuecomment-244851208
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error during the configure stage should be something like:
```
In file included from ./waftools/fragments/cocoa.m:3:
In file included from /nix/store/jj45q9jrzzrjqy00f53xdj87qncvc0sk-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/936h4qrq947hcdpcz7xl9dbhvcj0m01v-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:141:
In file included from /nix/store/936h4qrq947hcdpcz7xl9dbhvcj0m01v-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:7:
In file included from /nix/store/c0i2nq4vwcfnnf9a85nrh5xrby7mnc6c-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:39:
In file included from /nix/store/8ir16jcsxhr8fjfsm9ygvsqxlbm1znis-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CoreText.h:27:
In file included from /nix/store/8ir16jcsxhr8fjfsm9ygvsqxlbm1znis-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h:22:
In file included from /nix/store/8ir16jcsxhr8fjfsm9ygvsqxlbm1znis-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CTTypesetter.h:21:
/nix/store/8ir16jcsxhr8fjfsm9ygvsqxlbm1znis-apple-framework-CoreText/Library/Frameworks/CoreText.framework/Headers/CTLine.h:22:10: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
#include <CoreFoundation/CFAttributedString.h>
         ^
66 warnings and 1 error generated.
```
