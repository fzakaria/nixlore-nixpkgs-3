From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint: go: cannot find GOROOT directory: /nix/store/eeeee(...)e-go-1.11/share/go
Date: Thu, 22 Nov 2018 05:44:20 +0000
Message-ID: <50907.c440919362@nixpkgs.nixlore.dev>
In-Reply-To: <50907@nixpkgs.nixlore.dev>
References: <50907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50907#issuecomment-440919362
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, despite me not having GOROOT in my environment, go does know it's root when asked:
```
$ go env
GOARCH="amd64"
GOBIN=""
GOCACHE="/home/james/.cache/go-build"
GOEXE=""
GOFLAGS=""
GOHOSTARCH="amd64"
GOHOSTOS="linux"
GOOS="linux"
GOPATH="/home/james/go"
GOPROXY=""
GORACE=""
GOROOT="/nix/store/ylsa3qycj0cc83hqiay3j2zxywkd31m2-go-1.11/share/go"
GOTMPDIR=""
GOTOOLDIR="/nix/store/ylsa3qycj0cc83hqiay3j2zxywkd31m2-go-1.11/share/go/pkg/tool/linux_amd64"
GCCGO="gccgo"
CC="gcc"
CXX="g++"
CGO_ENABLED="1"
GOMOD="/home/james/devel/inbucket/go.mod"
CGO_CFLAGS="-g -O2"
CGO_CPPFLAGS=""
CGO_CXXFLAGS="-g -O2"
CGO_FFLAGS="-g -O2"
CGO_LDFLAGS="-g -O2"
PKG_CONFIG="pkg-config"
GOGCCFLAGS="-fPIC -m64 -pthread -fmessage-length=0 -fdebug-prefix-map=/tmp/go-build482138657=/tmp/go-build -gno-record-gcc-switches"

$ readlink -f (which go)
/nix/store/ylsa3qycj0cc83hqiay3j2zxywkd31m2-go-1.11/share/go/bin/go
```
