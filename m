From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go 1.11 fails with crypto/x509 and cgo
Date: Mon, 25 Feb 2019 14:27:06 +0000
Message-ID: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With go 1.11 installed via nix on darwin, compiling simple commands that import crypto/x509 via net/http fail to compile due to problems with darwin core header imports.

Error message: 'CoreFoundation/CoreFoundation.h' file not found

For the record, go itself builds fine via nix. xcode command line tools seem to be installed ok, at least `xcode-select --install` claims they're installed already.

### Steps to reproduce
```
$ cat x.go
package main

import (
	"net/http"
)

func main() {
	print("hello")
}
$ go build -o x x.go
# crypto/x509
/nix/store/mkcsimqjfw9s2b9rn77yvx5bpfgavpp2-go-1.11.5/share/go/src/crypto/x509/root_cgo_darwin.go:16:10: fatal error: 'CoreFoundation/CoreFoundation.h' file not found
#include <CoreFoundation/CoreFoundation.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
$ CGO_ENABLED=0 go build -o x x.go
# command-line-arguments
./x.go:4:2: imported and not used: "net/http"
```
(changing x.go to make proper use of the http package results in a working binary)

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(rob): `"nixpkgs-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/Users/rob/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56348
