From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unixODBCDrivers.msodbcsql17: add missing openssl dependency
Date: Mon, 21 Oct 2019 19:12:34 +0000
Message-ID: <71573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71573
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Partial fix for https://github.com/NixOS/nixpkgs/pull/67594. It turns out that the `isql` tool provided by the `unixODBC` package requires `openssl` to be working with `msodbcsql17`. If you run `ldd` on the `libmsodbcsql17` `.so` file from the old version compared to the new version (new and old defined by https://github.com/NixOS/nixpkgs/pull/67594) then you'll see `ldd` no longer lists `openssl`, even though `openssl` is still required for the `isql` tool to function. I'm not entirely sure about the details but `openssl` is listed as a dependency by microsoft and `isql` fails with
```
[08001][Microsoft][ODBC Driver 17 for SQL Server]SSL Provider: [OpenSSL library could not be loaded, make sure OpenSSL 1.0 or 1.1 is installed]
[08001][Microsoft][ODBC Driver 17 for SQL Server]Client unable to establish connection
```
if `openssl` isn't `patchelf`'d in... so this change is necessary.

**note:** `isql` is broken in `19.09` when using `msodbcsql17` and this PR requires backport.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @spencerjanssen as an FYI

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71573
base-commit: 2695914175575e9ad8ae9a602a9c9668ff6e24d5
