From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxwidgets fails to build on OSX
Date: Wed, 08 Jun 2016 09:21:12 +0000
Message-ID: <16066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16066
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here's the output that I get:
```
In file included from ./include/wx/osx/private.h:4:
./include/wx/osx/core/private.h:55:10: fatal error: 'Carbon/Carbon.h' file not found
#include <Carbon/Carbon.h>
         ^
4 warnings and 1 error generated.
Makefile:28754: recipe for target 'basedll_filefn.o' failed
make: *** [basedll_filefn.o] Error 1
builder for ‘/nix/store/ab4il1siki6x8vbr8lmjr0mp472674bi-wxwidgets-3.0.2.drv’ failed with exit code 2
```
### Steps to reproduce

E.g. `nix-env -i wxmaxima`.
## Technical details
- System: OS X 10.11.6 Beta (15G7b)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16066
