From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: built-in cross compile not working for non-simple cases
Date: Sat, 15 Dec 2018 19:56:43 +0000
Message-ID: <52260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52260
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Go has built-in cross-compilation support controlled via environment variables.

`GOOS=darwin GOARCH=amd64` and `GOOS=freebsd GOARCH=amd64` work fine for compiling hello world, but fail on more complex examples.

These builds succeed when running the pre-compiled go binaries from golang.org on Debian.

### Steps to reproduce

1. git clone https://github.com/jhillyerd/inbucket
2. cd inbucket
3. env GOOS=darwin GOARCH=amd64 go build ./cmd/inbucket
```
# os/user                                                                                                                                  
/nix/store/yh6p6ky7w2nfa64r3r7vhr5d5s1p87bk-go-1.11.2/share/go/src/os/user/getgrouplist_darwin.go: In function ‘mygetgrouplist’:           
/nix/store/yh6p6ky7w2nfa64r3r7vhr5d5s1p87bk-go-1.11.2/share/go/src/os/user/getgrouplist_darwin.go:16:11: warning: implicit declaration of function ‘getgrouplist’; did you mean ‘mygetgrouplist’? [-Wimplicit-function-declaration]
  int rv = getgrouplist(user, (int) group, buf, ngroups);
           ^~~~~~~~~~~~
           mygetgrouplist
# net
/nix/store/yh6p6ky7w2nfa64r3r7vhr5d5s1p87bk-go-1.11.2/share/go/src/net/cgo_bsd.go:15:72: could not determine kind of name for C.AI_MASK
```
4. env GOOS=freebsd GOARCH=amd64 go build ./cmd/inbucket
```
# runtime/cgo                                                                                                                              
gcc_freebsd_amd64.c:7:10: fatal error: sys/signalvar.h: No such file or directory
 #include <sys/signalvar.h>
          ^~~~~~~~~~~~~~~~~
compilation terminated.
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 18.09.1676.7e88992a8c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1676.7e88992a8c7"`
 - channels(james): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52260
