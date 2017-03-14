From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go 1.8 segfaults when importing cgo
Date: Tue, 14 Mar 2017 21:35:08 +0000
Message-ID: <23900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23900
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to compile a simple go program using cgo, it segfaults. People on #go-nuts said it worked okay for them on 1.8 on other distros.

### Steps to reproduce

main.go:

```go
package main

import "C"

func main() {
}
```

Run `go build main.go`, get

```
# command-line-arguments
/nix/store/4lvfb1rwpf2cfyx3rf6ki8j0rkiqk5jm-go-1.8/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
collect2: error: ld terminated with signal 11 [Segmentation fault]
/nix/store/kxf1p7l7lgm6j5mjzkiwcwzc98s9f1az-binutils-2.23.1/bin/ld: 
```

## Technical details

This is running with go 1.8 from nixpkgs master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23900
