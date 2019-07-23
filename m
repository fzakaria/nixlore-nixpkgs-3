From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update moto
Date: Tue, 23 Jul 2019 23:24:00 +0000
Message-ID: <65318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65318
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Partially help with #65287

backports isn't need by python3, while editing decided to:

-  update the package
-  add tests
- groom the dependencies.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
# nix path-info -Sh ....
/nix/store/jy0yqccn70mk7h1837rbdpvj74xfhw63-python2.7-moto-1.3.8         212.9M
/nix/store/f38r2ixcjnviq5vnc3ia4vk4mxzf3353-python2.7-moto-1.3.10        214.4M

/nix/store/9dyr50mfa43jbf5g84nq4svdpfl8i3fk-python3.7-moto-1.3.8         210.3M
/nix/store/pgnljjwla7a9iqkd04lzh1x5pbzag872-python3.7-moto-1.3.10        211.8M
```
```
$ ./result/bin/moto_server
 * Running on http://127.0.0.1:5000/ (Press CTRL+C to quit)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65318
base-commit: 2494f8465185ed4c46ed5ba2bd6f4ad23b7492a7
