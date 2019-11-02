From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] appdaemon: add setuptools
Date: Sat, 02 Nov 2019 21:54:20 +0000
Message-ID: <72628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken while reviewing #72617

before:
```
[nix-shell:/home/jon/.cache/nix-review/pr-72617]$ ./results/appdaemon/bin/appdaemon --help
Traceback (most recent call last):
  File "/nix/store/1wjaps7mwagg6mjk59f0cbc1cy6qxbkb-appdaemon-3.0.5/bin/.appdaemon-wrapped", line 6, in <module>
    from appdaemon.admain import main
  File "/nix/store/1wjaps7mwagg6mjk59f0cbc1cy6qxbkb-appdaemon-3.0.5/lib/python3.7/site-packages/appdaemon/admain.py", line 2, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'
```
after:
```
[14:51:41] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ ./result/bin/appdaemon --help
usage: appdaemon [-h] [-c CONFIG] [-p PIDFILE] [-t TICK] [-s STARTTIME]
                 [-e ENDTIME] [-i INTERVAL]
                 [-D {DEBUG,INFO,WARNING,ERROR,CRITICAL}] [-v] [-d]

optional arguments:
...
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72628
base-commit: cb481952609e300efdff8dd7678de4c0f687f218
