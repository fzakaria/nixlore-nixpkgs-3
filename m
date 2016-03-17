From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go packages capture paths under /tmp
Date: Thu, 17 Mar 2016 16:27:12 +0000
Message-ID: <13995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13995
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: (run `uname -a`)

  Linux nixos 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

  16.09pre78848.9549257 (Flounder)
- Nix version: (run `nix-env --version`)

  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

  "16.09pre78848.9549257"
## The compiled output of Go packages contains paths within /tmp which reflect the state of the build system outside the `buildInputs`

For example:
```
$ nix-build '<nixpkgs>' -A go15Packages.glog
$ strings result/share/go/pkg/linux_amd64/github.com/golang/glog.a|grep nix-build
```
The problem here is really the `.drv-0` in the paths as it is capturing the state of the system during the build, so different people will get different results regardless of the build inputs
### Expected result

There should be no results from the above command, or at least the results should be sanitised to not leak details of the build system
### Actual result

Lots of lines including things like:
`/tmp/nix-build-go1.5-glog-2015-07-31.drv-0/go/src/github.com/golang/glog/glog.go`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13995
