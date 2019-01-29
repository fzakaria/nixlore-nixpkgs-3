From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio-dlna: downgrade dep zeroconf to 0.19.1
Date: Tue, 29 Jan 2019 12:32:17 +0000
Message-ID: <54880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54880
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Python package zeroconf dropped support for Python 2 starting from
version 0.20.0, so we need to use the previous version, 0.19.1, for
pulseaudio-dlna.

0.19.1.nix was taken from 8655259bfe22b97686598345377062601480e615

See: https://github.com/jstasiak/python-zeroconf#0200

On `nixpkgs-unstable` the derivation of `pulseaudio-dlna` fails to evaluate. On `nixos-18.09` it builds but **non-fatally** throws a exception on start. **The exception does not seem to affect other functionalities.**
```plain
Exception in thread zeroconf-Engine:
Traceback (most recent call last):
  File "/nix/store/zr5b2d8hdyf3avsami9nfdmnqr1mvcq5-python-2.7.15/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/7yj4sncwz0fi6h528jyjqk1xg76cx8qi-python2.7-zeroconf-0.20.0/lib/python2.7/site-packages/zeroconf.py", line 1133, in run
    reader.handle_read(socket_)
  File "/nix/store/7yj4sncwz0fi6h528jyjqk1xg76cx8qi-python2.7-zeroconf-0.20.0/lib/python2.7/site-packages/zeroconf.py", line 1175, in handle_read
    msg = DNSIncoming(data)
  File "/nix/store/7yj4sncwz0fi6h528jyjqk1xg76cx8qi-python2.7-zeroconf-0.20.0/lib/python2.7/site-packages/zeroconf.py", line 644, in __init__
    self.read_questions()
  File "/nix/store/7yj4sncwz0fi6h528jyjqk1xg76cx8qi-python2.7-zeroconf-0.20.0/lib/python2.7/site-packages/zeroconf.py", line 667, in read_questions
    name = self.read_name()
  File "/nix/store/7yj4sncwz0fi6h528jyjqk1xg76cx8qi-python2.7-zeroconf-0.20.0/lib/python2.7/site-packages/zeroconf.py", line 756, in read_name
    t = length & 0xC0
TypeError: unsupported operand type(s) for &: 'str' and 'int'
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54880
base-commit: a98cebbc35278a8c92e0cb6f0c2813d814b25499
