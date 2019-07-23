From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] moto: fix colliding dependencies
Date: Tue, 23 Jul 2019 21:19:57 +0000
Message-ID: <65316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65316
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update jsondiff, and remove the jsondiff binary to prevent collision with jsonpatch effectively breaking the moto package.

closes #65287

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

TODO:
- [ ] Fix the `__pycache__/__init__.cpython-37.pyc` collision between `python3.7-backports.weakref-1.0.post1` and `python3.7-backports.tempfile-1.0`.
```
collision between `/nix/store/ns2w9qjcac97iw3j8sn1ygnmcxlhjgw8-python3.7-backports.weakref-1.0.post1/lib/python3.7/site-packages/backports/__pycache__/__init__.cpython-37.pyc' and `/nix/store/0v89qm932fmifhib68nlimwzlzr6bnyq-python3.7-backports.tempfile-1.0/lib/python3.7/site-packages/backports/__pycache__/__init__.cpython-37.pyc'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65316
base-commit: 57d5b0be29f512c1f6d3e83ec2fbb60ae2923679
