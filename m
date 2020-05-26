From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] usql: init at 0.7.8
Date: Tue, 26 May 2020 00:09:20 +0000
Message-ID: <88909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88909
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done
Build fails with
```
builder for '/nix/store/l5i7mkhkvdjash402608ybgkd6gswkga-usql-0.7.8.drv' failed with exit code 1; last 10 log lines:
  env/types.go:10:2: cannot find package "." in:
          /build/source/vendor/github.com/xo/terminfo
  drivers/sqlite3/sqlite3.go:11:2: cannot find package "." in:
     /build/source/vendor/github.com/xo/xoutil
  env/env.go:18:2: cannot find package "." in:
       /build/source/vendor/github.com/zaf/temp
  drivers/mymysql/mymysql.go:7:2: cannot find package "." in:
         /build/source/vendor/github.com/ziutek/mymysql/godrv
  drivers/mymysql/mymysql.go:9:2: cannot find package "." in:
     /build/source/vendor/github.com/ziutek/mymysql/mysql
[0 built (1 failed)]
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/88909
base-commit: 2a16738d41ce73ab96633c7cb0ea97ed321aac3e
