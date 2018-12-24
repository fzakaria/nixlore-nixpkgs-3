From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pg8000: fix build
Date: Mon, 24 Dec 2018 09:07:45 +0000
Message-ID: <52759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52759
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix error:
```
builder for '/nix/store/l9z1mns0jngdsjhcv19ws1id5c46z51m-python2.7-pg8000-1.12.3.drv' failed with exit code 1; last 10 log lines:
  adding 'pg8000-1.12.3.dist-info/WHEEL'
  adding 'pg8000-1.12.3.dist-info/top_level.txt'
  adding 'pg8000-1.12.3.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  installing
  /build/pg8000-1.12.3/dist /build/pg8000-1.12.3
  Processing ./pg8000-1.12.3-py2.py3-none-any.whl
  Collecting six>=1.10.0 (from pg8000==1.12.3)
    Could not find a version that satisfies the requirement six>=1.10.0 (from pg8000==1.12.3) (from versions: )
  No matching distribution found for six>=1.10.0 (from pg8000==1.12.3)
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/l9z1mns0jngdsjhcv19ws1id5c46z51m-python2.7-pg8000-1.12.3.drv' failed

```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52759
base-commit: 98436ba55a8b29fc5540f83d0bc209ba828a4fae
