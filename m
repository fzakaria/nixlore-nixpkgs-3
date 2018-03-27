From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] efl: patch binary to handle manual dependency on libcurl.so
Date: Tue, 27 Mar 2018 17:04:57 +0000
Message-ID: <37920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37920
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

EFL has a runtime dependency on `libcurl.so` that is manually linked with dlopen, as expalined in https://github.com/NixOS/nixpkgs/pull/25412#issuecomment-316076953.

Instead of wrapping all binaries that depends on EFL so that `libcurl.so` can be found, this PR patches the EFL library itself to add `libcurl.so` as a needed library. This way all binaries with such dependency on `libcurl.so` are automatically fixed. Therefore this also fixes the issue with some binaries that has not been wrapped, like `emixer` (from enlightenment).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37920
base-commit: fb1f35424e7dc10d83830ec7a1177f413e7e622c
