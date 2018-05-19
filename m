From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building a go package with local imports
Date: Sat, 19 May 2018 07:39:25 +0000
Message-ID: <40756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40756
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: have no idea about Go, trying to package [`wireguard-go`](https://git.zx2c4.com/wireguard-go/about/).

Everything works well when I follow their build instructions:

~~~
[nix-shell:~/proj/wireguard-go]$ export GOPATH=$(pwd)/gopath
[nix-shell:~/proj/wireguard-go]$ go get -d
[nix-shell:~/proj/wireguard-go]$ go build
(ok)
~~~

As far as I understand, the important thing here is that `$GOPATH` points inside the build directory. If I instead restructure the project into what seems to be a standard in the Go world first (as far as I could understand), things get hairy:

~~~
[nix-shell:~/proj/wireguard-go]$ mkdir -p src/wireguard-go
[nix-shell:~/proj/wireguard-go]$ mv * src/wireguard-go/
mv: cannot move 'src' to a subdirectory of itself, 'src/wireguard-go/src'
[nix-shell:~/proj/wireguard-go]$ export GOPATH=$(pwd)
[nix-shell:~/proj/wireguard-go]$ cd src/wireguard-go/
[nix-shell:~/proj/wireguard-go/src/wireguard-go]$ go get
device.go:9:2: local import "./ratelimiter" in non-local package
tun_darwin.go:9:2: local import "./rwcancel" in non-local package
noise-protocol.go:9:2: local import "./tai64n" in non-local package
cookie.go:9:2: local import "./xchacha20poly1305" in non-local package
~~~~

My understanding from reading the builder code is that Go infrastructure in nixpkgs does it the second way. What I read is that the standard Go tools don’t really work well with local imports, but, as my first example demonstrates, it is still possible.

So, would it make sense to add an option to the standard builder that will cause it to build the package the first way? How should I proceed with `wireguard-go`? I can try to use standard `mkDerivation` but then I’m not sure how to handle dependencies, as I would like to still be able to use `go2nix`. Would it be a good idea to ask the authors of `wireguard-go` to get rid of the local imports?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40756
