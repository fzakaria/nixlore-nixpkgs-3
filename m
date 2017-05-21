From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build simple Go program that makes use of C bindings
Date: Sun, 21 May 2017 10:17:42 +0000
Message-ID: <25959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25959
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using go + stdenv.cc I am unable to build a simple Go program that makes use of C bindings. The program is a testcase from the Go compiler repository ( https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go ) . The build fails with an error message like this:

```
# command-line-arguments
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:5:8: error: enumerator value for '__cgo_enum__2' is not an integer constant
cgo-dwarf-inference:8:2: error: initializer element is not constant
cgo-dwarf-inference:8:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:10:2: error: initializer element is not constant
cgo-dwarf-inference:10:2: note: (near initialization for '__cgodebug_data[2]')
```

### Steps to reproduce

```
nix-shell --pure -p stdenv.cc go wget
wget https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go
go build issue14669.go

warning: GOPATH set to GOROOT (/nix/store/56c4drb35ww6475r8w43i6706mzyma6p-go-1.8.1/share/go) has no effect
# command-line-arguments
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:5:8: error: enumerator value for '__cgo_enum__2' is not an integer constant
cgo-dwarf-inference:8:2: error: initializer element is not constant
cgo-dwarf-inference:8:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:10:2: error: initializer element is not constant
cgo-dwarf-inference:10:2: note: (near initialization for '__cgodebug_data[2]')
```

Another example is geth, the go ethereum client, in version 1.6.1:

```
nix-shell --pure -p stdenv.cc go wget
wget https://github.com/ethereum/go-ethereum/archive/v1.6.1.tar.gz
tar xf v1.6.1.tar.gz
cd go-ethereum-1.6.1
make

[ ... some output omitted ... ]
github.com/ethereum/go-ethereum/vendor/github.com/naoina/toml
github.com/ethereum/go-ethereum/p2p/nat
github.com/ethereum/go-ethereum/vendor/github.com/gizak/termui
# github.com/ethereum/go-ethereum/vendor/github.com/karalabe/hid
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:10:8: error: enumerator value for '__cgo_enum__7' is not an integer constant
cgo-dwarf-inference:18:2: error: initializer element is not constant
cgo-dwarf-inference:18:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:25:2: error: initializer element is not constant
cgo-dwarf-inference:25:2: note: (near initialization for '__cgodebug_data[7]')
github.com/ethereum/go-ethereum/internal/jsre
github.com/ethereum/go-ethereum/console
github.com/ethereum/go-ethereum/crypto
[ ... some output omitted ... ]
github.com/ethereum/go-ethereum/miner
github.com/ethereum/go-ethereum/light
github.com/ethereum/go-ethereum/eth/gasprice
util.go:44: exit status 2
exit status 1
make: *** [Makefile:15: geth] Error 1
```

Switching to clang instead seems to be a workaround for the problem:

```
nix-shell --pure -p clang go wget
wget https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go
go build issue14669.go
```

This last command builds successfully.

## Technical details

* System: 17.09.git.bb37fc9 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09.git.bb37fc90c7
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25959
