From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot install syncthing
Date: Wed, 12 Dec 2018 00:55:33 +0000
Message-ID: <51892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51892
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
syncthing fails to instal with `nix-env -i syncthing`. Here is the relevant log

```
warning: name collision in input Nix expressions, skipping '/home/null/.nix-defexpr/channels_root/nixos'
installing 'syncthing-0.14.52'
these derivations will be built:
  /nix/store/3bz92qxq9pw38b2nlv4dpcvrnsp5qbjv-syncthing-0.14.52.drv
building '/nix/store/3bz92qxq9pw38b2nlv4dpcvrnsp5qbjv-syncthing-0.14.52.drv'...
unpacking sources
unpacking source archive /nix/store/41qyzb3m6z0pnwfn864i2cf0f870r90k-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
GOPATH is /build/syncthing-9e3e8324
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
github.com/syncthing/syncthing/vendor/golang.org/x/net/internal/iana
github.com/syncthing/syncthing/vendor/github.com/gobwas/glob/util/runes
github.com/syncthing/syncthing/vendor/github.com/vitrun/qart/gf256
github.com/syncthing/syncthing/vendor/golang.org/x/crypto/blowfish
runtime/cgo
github.com/syncthing/syncthing/vendor/github.com/petermattis/goid
github.com/syncthing/syncthing/vendor/golang.org/x/sys/unix
...
go build runtime/cgo: open /nix/store/yh6p6ky7w2nfa64r3r7vhr5d5s1p87bk-go-1.11.2/share/go/pkg/linux_amd64/runtime/cgo.a: permission denied
exit status 1
exit status 1
builder for '/nix/store/3bz92qxq9pw38b2nlv4dpcvrnsp5qbjv-syncthing-0.14.52.drv' failed with exit code 1
error: build of '/nix/store/3bz92qxq9pw38b2nlv4dpcvrnsp5qbjv-syncthing-0.14.52.drv' failed

```

### Steps to reproduce

`nix-env -i syncthing`

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 19.03pre162412.6449501902c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(null): `"nixos-19.03pre162412.6449501902c"`
 - channels(root): `"nixos-19.03pre162412.6449501902c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51892
