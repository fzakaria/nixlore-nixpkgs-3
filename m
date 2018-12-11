From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jdk11_headless: fix the build on amd64
Date: Tue, 11 Dec 2018 06:35:01 +0000
Message-ID: <51860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51860
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #51859:
```
checking user specified JVM feature list...
configure: error: Cannot continue
configure: Unknown JVM features specified: "zgc--enable-headless-only"
configure: The available JVM features are: "aot cds cmsgc compiler1 compiler2 dtrace epsilongc g1gc graal jfr jni-check jvmci jvmti link-time-opt management minimal nmt parallelgc serialgc services static-build vm-structs zero zgc"
configure exiting with result code 1
builder for '/nix/store/1awwzd98crcgxad3srdkv8smhxgiz2qp-openjdk-11.0.1-b13.drv' failed with exit code 1
```
###### Motivation for this change

Fix build breakage introduced in https://github.com/NixOS/nixpkgs/commit/162914742327002d49bd1dde424d399842ff7b5f

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I verified that this unbreaks the configure step; it now does
```
<3>====================================================
<3>A new configuration has been successfully created in
<3>/build/jdk11u-jdk-11.0.1+13/build/linux-x86_64-normal-server-release
<3>using configure arguments '--prefix=/nix/store/hc9zyzfvzijra93b3n0a97q7wzazw0w0-openjdk-11.0.1-b13 --with-boot-jdk=/nix/store/i0himc6fzacdjkhasw5bmwkywdmpi89b-openjdk-bootstrap/lib/openjdk --with-update-version=11.0.1 --with-build-number=13 --with-milestone=fcs --enable-unlimited-crypto --disable-debug-symbols --with-zlib=system --with-giflib=system --with-stdc++lib=dynamic --with-extra-cflags='-Wno-error=deprecated-declarations -Wno-error=format-contains-nul -Wno-error=unused-result' --with-jvm-features=zgc --enable-headless-only'.
<3>
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51860
base-commit: 9fba490258e127b533c342562f008fb07f0fa960
