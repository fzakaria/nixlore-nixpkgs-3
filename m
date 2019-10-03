From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20190702 -> 0.0.20190913
Date: Thu, 03 Oct 2019 20:49:31 +0000
Message-ID: <68919.c538122560@nixpkgs.nixlore.dev>
In-Reply-To: <68919@nixpkgs.nixlore.dev>
References: <68919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68919#issuecomment-538122560
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't compiling for me on macOS

```
> nix-env -iA nixpkgs.wireguard-tools
installing 'wireguard-tools-0.0.20190913'
these derivations will be built:
  /nix/store/0482j0x2mjwaqy8wbl122k8617rlx18j-wireguard-go-0.0.20190517.drv
  /nix/store/c521i5mq83d63dnysh0ysgplz07dsapd-wireguard-tools-0.0.20190913.drv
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
cannot build derivation '/nix/store/c521i5mq83d63dnysh0ysgplz07dsapd-wireguard-tools-0.0.20190913.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c521i5mq83d63dnysh0ysgplz07dsapd-wireguard-tools-0.0.20190913.drv' failed
```
