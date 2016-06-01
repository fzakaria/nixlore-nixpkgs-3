From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pstoedit: depend on libwebp to fix linker failure
Date: Wed, 01 Jun 2016 09:21:24 +0000
Message-ID: <15888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15888
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I can not install pstoedit by `nix-env -i pstoedit`, because the compilation failed with

```
/nix/store/kqy04h4bifynyvvd12r389zhrnkczjs8-binutils-2.26/bin/ld: cannot find -lwebp
collect2: error: ld returned 1 exit status
Makefile:569: recipe for target 'libpstoedit.la' failed
make[2]: *** [libpstoedit.la] Error 1
make[2]: Leaving directory '/tmp/nix-build-pstoedit-3.62.drv-0/pstoedit-3.62/src'
Makefile:452: recipe for target 'all' failed
make[1]: *** [all] Error 2
make[1]: Leaving directory '/tmp/nix-build-pstoedit-3.62.drv-0/pstoedit-3.62/src'
Makefile:278: recipe for target 'all-recursive' failed
make: *** [all-recursive] Error 1
builder for ‘/nix/store/3nzpahndhx6xzcafgkfyamvki1lrkqvj-pstoedit-3.62.drv’ failed with exit code 2
error: build of ‘/nix/store/3nzpahndhx6xzcafgkfyamvki1lrkqvj-pstoedit-3.62.drv’ failed
```

However I am not sure whether this is a good fix or not, since the automatic build of this package on hydra looks fine.
cc @joachifm 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15888
base-commit: a6593a16f7aa1de03ed0d4f36e8bfb68c0459df5
