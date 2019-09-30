From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zeek: 2.5.5 -> 3.0.0
Date: Mon, 30 Sep 2019 02:36:24 +0000
Message-ID: <70046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70046
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

superseeds and closes https://github.com/NixOS/nixpkgs/pull/62695

---
feedback from @tobim in #62695:
>Add caf to buildInputs and "-DCAF_ROOT_DIR=${caf}" to cmakeFlags, otherwise the internal version will be used adding unnecessary compilation time.

unfortunately, I can't get it to built with the `caf` from nixpkgs
> Add rocksdb to buildInputs to enable brokers store module.

done
> The broker python bindings require the ipaddress module which was introduced in python-3.3, so the python parameter should be switched to python3.

Not necessary, python2 users can still install python-ipaddress from pypi
>It would be nice to have a toPythonModule entry in pythonPackages.nix, otherwise the module will be hidden from users.

Since I'm not familiar with the toPythonModule behavior, I’m going to tackle this later
>The geoip dependency can be replaced with libmaxminddb, this also enables a requirement for ncurses in one of the tests.

done

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @tobim, I'd appreciate it you could review this PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70046
base-commit: 50675916d11a7f2155acb05151c78d5f06f6bb6f
