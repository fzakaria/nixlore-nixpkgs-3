From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Mon, 24 Feb 2020 13:47:35 +0000
Message-ID: <56348.c590327342@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-590327342
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to produce a minimal example it turned out that the problem I have is actually https://github.com/NixOS/nixpkgs/issues/69401, which has something to do with permissions on `$GOPATH`. So this issue does not apply - which is good, I guess.

For posterity: What I was really trying to do was using `github.com/stretchr/testify` in my tests, and that needs hashing somewhere in its dependencies. But for simplicity let us take @svend's minimal example:

`$ cat main.go`
```go
package main

/*
#cgo CFLAGS: -mmacosx-version-min=10.6 -D__MAC_OS_X_VERSION_MAX_ALLOWED=1080
#cgo LDFLAGS: -framework CoreFoundation -framework Security

#include <CoreFoundation/CoreFoundation.h>
*/
import "C"

func main() {}
```
`$ cat go.mod`
```go
module example.com/x
```
 `$ cat default.nix`
```nix
let
  nixpkgs = builtins.fetchGit {
    name = "nixpkgs";
    url = "https://github.com/NixOS/nixpkgs-channels";
    ref = "nixos-19.09";
    rev = "b9cb3b2fb2f45ac8f3a8f670c90739eb34207b0e";
  };
  pkgs = import (nixpkgs) {};
in
pkgs.buildGoModule {
  pname = "x";
  version = "0";
  modSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
  src = ./.;
}
```
Then we try to build the thing inside `nix-shell`:
```shell
$ nix-shell
$ go build
go: failed to create cache directory /nix/store/3702mrbj6jc9vry6m9bdcl2qany7892r-go-1.12.16/share/go/pkg/mod/cache: mkdir /nix/store/3702mrbj6jc9vry6m9bdcl2qany7892r-go-1.12.16/share/go/pkg/mod: permission denied
```
This is what happens in the above issue. Let us work around it with sudo:
```shell
$ sudo go build
# example.com/x
./x.go:7:10: fatal error: 'CoreFoundation/CoreFoundation.h' file not found
#include <CoreFoundation/CoreFoundation.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
Here I got stuck yesterday, but then I remembered that `sudo` spawns a new environment. We need to carry over the one from `nix-shell` with `sudo -E`:
```shell
$ sudo -E go build
$ ls
default.nix  go.mod  x	x.go
```
So that worked. Unfortunately `go.mod` and the `x` binary are now owned by `root`. As noted in https://github.com/NixOS/nixpkgs/issues/69401#issue-498086212, unsetting `$GOPATH` fixes the initial permission problem. Let us fix this in `default.nix`:
 `$ cat default.nix`
```nix
# ...
pkgs.buildGoModule {
  # ...
  shellHook = ''
    unset GOPATH
  '';
}
```
Interestingly the issue does not occur when running `nix-build`, so this really is a problem with the Go environment, and has nothing to do with `buildGoModule`.
