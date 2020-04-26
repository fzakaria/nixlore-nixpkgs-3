From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Sun, 26 Apr 2020 20:46:20 +0000
Message-ID: <86078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updating the `p4v` version to get rid of `openssl_1_0_2`.

Unfortunately, this does not work. When running `p4merge -V`, the following error is printed:
```
$ p4merge -V
/nix/store/q9xqk2ysx5vd7q8qh5msklq9jwcfn9bh-p4v-2020.1.1946989/bin/p4merge.bin: symbol lookup error: /nix/store/q9xqk2ysx5vd7q8qh5msklq9jwcfn9bh-p4v-2020.1.1946989/bin/p4merge.bin: undefined symbol: _ZNSt20bad_array_new_lengthD1Ev, version Qt_5
```
When I use the whole `/lib` folder as provided by upstream, then it works, but obviously it does not use the system Qt version then and I don't know what effects this might have.

@ttuegel can you help me out here what the problem might be?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/86078
base-commit: c351f2877ccc24e02bf46b446f01f19f1b4e34cf
