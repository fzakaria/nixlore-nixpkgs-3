From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rbtools: propagate setuptools
Date: Tue, 15 Oct 2019 12:28:08 +0000
Message-ID: <71180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71180
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

rbtools is broken because it is missing `setuptools`:
```
Traceback (most recent call last):
  File "/nix/store/h0w1wr06n5wyk7v978n8ysyajw2m55m9-python2.7-rbtools-0.7.2/bin/.rbt-wrapped", line 7, in <module>
    from rbtools.commands.main import main
  File "/nix/store/h0w1wr06n5wyk7v978n8ysyajw2m55m9-python2.7-rbtools-0.7.2/lib/python2.7/site-packages/rbtools/commands/__init__.py", line 16, in <module>
    from rbtools.api.client import RBClient
  File "/nix/store/h0w1wr06n5wyk7v978n8ysyajw2m55m9-python2.7-rbtools-0.7.2/lib/python2.7/site-packages/rbtools/api/client.py", line 5, in <module>
    from rbtools.api.transport.sync import SyncTransport
  File "/nix/store/h0w1wr06n5wyk7v978n8ysyajw2m55m9-python2.7-rbtools-0.7.2/lib/python2.7/site-packages/rbtools/api/transport/sync.py", line 4, in <module>
    from rbtools.api.factory import create_resource
  File "/nix/store/h0w1wr06n5wyk7v978n8ysyajw2m55m9-python2.7-rbtools-0.7.2/lib/python2.7/site-packages/rbtools/api/factory.py", line 3, in <module>
    from rbtools.api.resource import (CountResource, ItemResource,
  File "/nix/store/h0w1wr06n5wyk7v978n8ysyajw2m55m9-python2.7-rbtools-0.7.2/lib/python2.7/site-packages/rbtools/api/resource.py", line 6, in <module>
    from pkg_resources import parse_version
ImportError: No module named pkg_resources
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71180
base-commit: 04f706e9286f7e28fa55bb8face330b6638a5ad7
