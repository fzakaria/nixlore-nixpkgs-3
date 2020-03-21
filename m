From: "tsaeger" <tsaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gotools: fix on darwin
Date: Sat, 21 Mar 2020 19:29:24 +0000
Message-ID: <83103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83103
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add buildInputs necessary to build on darwin.

###### Motivation for this change

Encountered this build error on OSX:
```
~/w/nix ❯❯❯ nix-build -E 'with import <nixpkgs> {}; callPackage ./nixpkgs/pkgs/development/tools/gotools/default.nix {}'                                                                            ✘ 1
these derivations will be built:
  /nix/store/z4ylx5m6fv4j80087vcgg1zfsv7dd5vf-gotools-unstable-2019-11-14.drv
building '/nix/store/z4ylx5m6fv4j80087vcgg1zfsv7dd5vf-gotools-unstable-2019-11-14.drv'...
unpacking sources
unpacking source archive /nix/store/d72ckdfrf1wxfh1xijil0688h8mygygg-tools-4191b8c
source root is tools-4191b8c
patching sources
configuring
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/vet' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/vet'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/objdump' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/objdump'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/asm' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/asm'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/trace' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/trace'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/pprof' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/pprof'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/dist' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/dist'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/pack' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/pack'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/addr2line' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/addr2line'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/compile' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/compile'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/link' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/link'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/cgo' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/cgo'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/nm' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/nm'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/fix' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/fix'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/test2json' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/test2json'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/api' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/api'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/doc' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/doc'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/buildid' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/buildid'
'/nix/store/296l2zxkydc4nzavsiyjikg5xaqi3v09-gotools-unstable-2019-11-14/bin/cover' -> '/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/pkg/tool/darwin_amd64/cover'
building
Building subPackage ./benchmark/parse
golang.org/x/tools/benchmark/parse
Building subPackage ./blog
golang.org/x/tools/blog/atom
golang.org/x/tools/present
runtime/cgo
net
crypto/x509
# crypto/x509
/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/src/crypto/x509/root_cgo_darwin.go:17:10: fatal error: 'Security/Security.h' file not found
#include <Security/Security.h>
         ^~~~~~~~~~~~~~~~~~~~~
1 error generated.
builder for '/nix/store/z4ylx5m6fv4j80087vcgg1zfsv7dd5vf-gotools-unstable-2019-11-14.drv' failed with exit code 1
error: build of '/nix/store/z4ylx5m6fv4j80087vcgg1zfsv7dd5vf-gotools-unstable-2019-11-14.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [Mostly] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83103
base-commit: 1ff9d94f38c739b9d1e914651c1136f94749e159
