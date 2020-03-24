From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tut: init at 0.0.2
Date: Tue, 24 Mar 2020 15:59:20 +0000
Message-ID: <83299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83299
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw this on reddit... if someone could give me a pointer with the error below... I'd finish this.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
$ nix-build -A tut
these derivations will be built:
  /nix/store/nmfz3rqvag3p1a509wx0rrbn4q1ggk3r-tut-0.0.2.drv 
building '/nix/store/nmfz3rqvag3p1a509wx0rrbn4q1ggk3r-tut-0.0.2.drv'...
unpacking sources
unpacking source archive /nix/store/fb13jd7gmk6dji255h3iigkr64hfd3vq-source
source root is source
patching sources
configuring       
building                    
go/src/github.com/RasmusLindroth/tut/config.go:6:2: cannot find package "github.com/gdamore/tcell" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/github.com/gdamore/tcell (from $GOROOT)
        /build/go/src/github.com/gdamore/tcell (from $GOPATH)
go/src/github.com/RasmusLindroth/tut/config.go:7:2: cannot find package "github.com/kyoh86/xdg" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/github.com/kyoh86/xdg (from $GOROOT)
        /build/go/src/github.com/kyoh86/xdg (from $GOPATH)
go/src/github.com/RasmusLindroth/tut/account.go:8:2: cannot find package "github.com/mattn/go-mastodon" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/github.com/mattn/go-mastodon (from $GOROOT)
        /build/go/src/github.com/mattn/go-mastodon (from $GOPATH)
go/src/github.com/RasmusLindroth/tut/util.go:14:2: cannot find package "github.com/microcosm-cc/bluemonday" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/github.com/microcosm-cc/bluemonday (from $GOROOT)
        /build/go/src/github.com/microcosm-cc/bluemonday (from $GOPATH)
go/src/github.com/RasmusLindroth/tut/account.go:9:2: cannot find package "github.com/pelletier/go-toml" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/github.com/pelletier/go-toml (from $GOROOT)
        /build/go/src/github.com/pelletier/go-toml (from $GOPATH)             
go/src/github.com/RasmusLindroth/tut/app.go:5:2: cannot find package "github.com/rivo/tview" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/github.com/rivo/tview (from $GOROOT)
        /build/go/src/github.com/rivo/tview (from $GOPATH)
go/src/github.com/RasmusLindroth/tut/util.go:16:2: cannot find package "golang.org/x/net/html" in any of:
        /nix/store/nha5hv6zzdixkdp6icz8319ylk0ii60n-go-1.14/share/go/src/golang.org/x/net/html (from $GOROOT)
        /build/go/src/golang.org/x/net/html (from $GOPATH)                                                             
builder for '/nix/store/nmfz3rqvag3p1a509wx0rrbn4q1ggk3r-tut-0.0.2.drv' failed with exit code 1
error: build of '/nix/store/nmfz3rqvag3p1a509wx0rrbn4q1ggk3r-tut-0.0.2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83299
base-commit: 7c345bb6943fdb4e4306bbc8064d10956038b0c9
