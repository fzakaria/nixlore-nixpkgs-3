From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] zeronet: init at 0.6.0
Date: Tue, 21 Nov 2017 20:53:25 +0000
Message-ID: <31910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closing #31566

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

As upstream does not ship a `setup.py` in the repository, we have to copy the sources "by hand" to `$out/bin`. Unfortunately, that somehow breaks the code and it fails with
```
- Starting ZeroNet...
ERROR:root:Unhandled exception: No module named gevent
Traceback (most recent call last):
  File "/nix/store/zhycgdhdradx0ihl5nf5a379y5krpm6l-zeronet-0.6.0/bin/.zeronet.py-wrapped", line 19, in main
    import main
  File "/nix/store/zhycgdhdradx0ihl5nf5a379y5krpm6l-zeronet-0.6.0/bin/src/main.py", line 9, in <module>
    import gevent
ImportError: No module named gevent
Traceback (most recent call last):
  File "/nix/store/zhycgdhdradx0ihl5nf5a379y5krpm6l-zeronet-0.6.0/bin/.zeronet.py-wrapped", line 92, in <module>
    main()
  File "/nix/store/zhycgdhdradx0ihl5nf5a379y5krpm6l-zeronet-0.6.0/bin/.zeronet.py-wrapped", line 65, in main
    traceback.print_exc(file=open(config.log_dir + "/error.log", "a"))
AttributeError: 'Config' object has no attribute 'log_dir'
```
(There's also no configuration as it seems)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31910
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
