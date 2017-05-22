From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simple Go program that makes use of C bindings
Date: Mon, 22 May 2017 12:04:07 +0000
Message-ID: <25959.c303080857@nixpkgs.nixlore.dev>
In-Reply-To: <25959@nixpkgs.nixlore.dev>
References: <25959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25959#issuecomment-303080857
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aw, I was wondering how to get rid of that warning. The warning is gone, but it doesn't seem to have helped:

```
nix-shell --pure -p stdenv.cc go wget which
export GOROOT=$(mktemp -d --suffix=-goroot)
which go
  /nix/store/56c4drb35ww6475r8w43i6706mzyma6p-go-1.8.1/bin/go
ln -sv /nix/store/56c4drb35ww6475r8w43i6706mzyma6p-go-1.8.1/share/go/* $GOROOT
ln -svf /nix/store/56c4drb35ww6475r8w43i6706mzyma6p-go-1.8.1/bin $GOROOT 
wget https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go
go build issue14669.go

# command-line-arguments
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:5:8: error: enumerator value for '__cgo_enum__2' is not an integer constant
cgo-dwarf-inference:8:2: error: initializer element is not constant
cgo-dwarf-inference:8:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:10:2: error: initializer element is not constant
cgo-dwarf-inference:10:2: note: (near initialization for '__cgodebug_data[2]')
```

I originally ran into this issue when I tried to upgrade that linked Nix expression. Version 1.4.7 of go-ethereum compiles just fine, but 1.6.1 doesn't, because now one of the dependencies makes use of some kind of C bindings.

While playing around with it I also switched over to using `buildGoPackage` in the Nix expression, but that also didn't help. Switching to clang helped in the end. That version can be found here: https://github.com/javgh/nixpkgs/blob/go-ethereum/pkgs/applications/altcoins/go-ethereum.nix

But that's just a workaround and I would assume that other Go packages will at some point also run into this problem when they just use `stdenv.cc` or `buildGoPackage`.
