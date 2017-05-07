From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simple go program from the upstream repository fails to compile
Date: Sun, 07 May 2017 22:29:17 +0000
Message-ID: <25599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25599
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A year ago an issue was filed for the Go compiler ( https://github.com/golang/go/issues/14669 ) that showed that passing optimization flags to cgo would break it. This bug was fixed upstream and a test case has been added.

That same testcase does not seem to compile under NixOS however. I'm new to both NixOS and go, so I'm not quite sure what's going on.

### Steps to reproduce

Test case from upstream:

```
wget https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go
cat issue14669.go
```

```
// Copyright 2016 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

// Issue 14669: test that fails when build with CGO_CFLAGS selecting
// optimization.

package p

/*
const int E = 1;

typedef struct s {
	int       c;
} s;
*/
import "C"

func F() {
	_ = C.s{
		c: C.E,
	}
}
```

Attempt to build it:

```
nix-shell -p go gcc
go build -x issue14669.go 
```

```
warning: GOPATH set to GOROOT (/nix/store/k114bnw0gzag4b07492dgxi2gs858xrl-go-1.8/share/go) has no effect
WORK=/run/user/1000/go-build864270593
mkdir -p $WORK/command-line-arguments/_obj/
mkdir -p $WORK/
cd /tmp/g
CGO_LDFLAGS="-g" "-O2" /nix/store/k114bnw0gzag4b07492dgxi2gs858xrl-go-1.8/share/go/pkg/tool/linux_amd64/cgo -objdir $WORK/command-line-arguments/_obj/ -importpath command-line-arguments -- -I $WORK/command-line-arguments/_obj/ -g -O2 issue14669.go
# command-line-arguments
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:5:8: error: enumerator value for '__cgo_enum__2' is not an integer constant
cgo-dwarf-inference:8:2: error: initializer element is not constant
cgo-dwarf-inference:8:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:10:2: error: initializer element is not constant
cgo-dwarf-inference:10:2: note: (near initialization for '__cgodebug_data[2]')
```




## Technical details

* System: 17.09pre106916.c5badb123a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre106916.c5badb123a
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25599
