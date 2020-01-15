From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Wed, 15 Jan 2020 02:06:47 +0000
Message-ID: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[7.1.2 (2020-04-25)](https://github.com/python-pillow/Pillow/blob/master/CHANGES.rst#712-2020-04-25)
[7.1.1 (2020-04-02)](https://github.com/python-pillow/Pillow/blob/master/CHANGES.rst#711-2020-04-02)
[7.1.0 (2020-04-01)](https://github.com/python-pillow/Pillow/blob/master/CHANGES.rst#710-2020-04-01)
[7.0.0 (2020-01-02)](https://github.com/python-pillow/Pillow/blob/master/CHANGES.rst#700-2020-01-02)

#### Support for Python 2.7 has been dropped
___
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
___

`python -m PIL` confirms `7.0.0`
```
--------------------------------------------------------------------
Pillow 7.0.0
Python 3.7.6 (default, Dec 18 2019, 19:23:55)
       [GCC 9.2.0]
--------------------------------------------------------------------
...
```
This feature was introduced in https://github.com/python-pillow/Pillow/pull/3870, so running `python -m PIL` before `7.0.0` will print: `python3.7: No module named PIL.__main__; 'PIL' is a package and cannot be directly executed`

`nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` passed, but is there anything more in depth I can do to test reverse dependencies or etc?

The only thing I can think of is any libraries that might depend on this but don't require python2.7, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77714
base-commit: 46fcaf3c8a13f32e2c147fd88f97c4ad2d3b0f27
