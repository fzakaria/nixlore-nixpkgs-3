From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard-go fails to compile on darwin
Date: Thu, 03 Oct 2019 21:14:37 +0000
Message-ID: <70350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70350
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't compile `wireguard-go` on macOS:
```
> nix-build -A wireguard-go '<nixpkgs>'
these derivations will be built:
  /nix/store/0482j0x2mjwaqy8wbl122k8617rlx18j-wireguard-go-0.0.20190517.drv
building '/nix/store/0482j0x2mjwaqy8wbl122k8617rlx18j-wireguard-go-0.0.20190517.drv'...
unpacking sources
unpacking source archive /nix/store/vshdawjvk9hh8ab409ab39lxlqixjq3x-source
source root is source
patching sources
configuring
unpacking source archive /nix/store/hj7arpxk70k8qqsq568g62k3wacnyfpd-go-winio
unpacking source archive /nix/store/a511h57qlfkb5k9a99xz2fiwwl98gas6-errors
unpacking source archive /nix/store/4icd0gnfcvq9drcs47d5pg0bmm1qj70c-crypto-a29dc8f
unpacking source archive /nix/store/7iaxclf4q747qvdaihg5q2mf2xmbhpq2-net-7f726ca
unpacking source archive /nix/store/0apysc7pr5vmjhs1asqah41mi1iqxrps-sys-a43fa87
unpacking source archive /nix/store/1swr6745l26rx0k5qyvizjnpqfmcddi3-text
building
go/src/git.zx2c4.com/wireguard-go/main.go:18:2: cannot find package "golang.zx2c4.com/wireguard/device" in any of:
        /nix/store/46q050s2wny5kmp1yssk1bsszwykg523-go-1.12.9/share/go/src/golang.zx2c4.com/wireguard/device (from $GOROOT)
        /private/var/folders/bg/mvwkzdvx2gj0ymqcd_8_4vp00000gn/T/nix-build-wireguard-go-0.0.20190517.drv-0/go/src/golang.zx2c4.com/wireguard/device (from $GOPATH)
go/src/git.zx2c4.com/wireguard-go/main.go:19:2: cannot find package "golang.zx2c4.com/wireguard/ipc" in any of:
        /nix/store/46q050s2wny5kmp1yssk1bsszwykg523-go-1.12.9/share/go/src/golang.zx2c4.com/wireguard/ipc (from $GOROOT)
        /private/var/folders/bg/mvwkzdvx2gj0ymqcd_8_4vp00000gn/T/nix-build-wireguard-go-0.0.20190517.drv-0/go/src/golang.zx2c4.com/wireguard/ipc (from $GOPATH)
go/src/git.zx2c4.com/wireguard-go/main.go:20:2: cannot find package "golang.zx2c4.com/wireguard/tun" in any of:
        /nix/store/46q050s2wny5kmp1yssk1bsszwykg523-go-1.12.9/share/go/src/golang.zx2c4.com/wireguard/tun (from $GOROOT)
        /private/var/folders/bg/mvwkzdvx2gj0ymqcd_8_4vp00000gn/T/nix-build-wireguard-go-0.0.20190517.drv-0/go/src/golang.zx2c4.com/wireguard/tun (from $GOPATH)
builder for '/nix/store/0482j0x2mjwaqy8wbl122k8617rlx18j-wireguard-go-0.0.20190517.drv' failed with exit code 1
error: build of '/nix/store/0482j0x2mjwaqy8wbl122k8617rlx18j-wireguard-go-0.0.20190517.drv' failed
```
**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(eridius): `"nixpkgs-20.03pre194957.bef773ed53f"`
 - nixpkgs: `/Users/eridius/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: wireguard-go
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70350
