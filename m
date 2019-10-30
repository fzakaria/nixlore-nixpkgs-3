From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnxruntime: 0.5.0 -> 1.0.0
Date: Wed, 30 Oct 2019 18:30:58 +0000
Message-ID: <72315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
just had a release ~12 hrs ago

https://github.com/microsoft/onnxruntime/releases

updated some of the metadata, and enabled parallel-building

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
```
[11:28:31] jon@jon-workstation ~/projects/nixpkgs (bump-onnxruntime)
$ nix path-info -Sh ./result
/nix/store/nh33kjq4nlx9zi6rv6yk5h3px766w5pw-onnxruntime-1.0.0     42.1M
$ nix path-info -Sh ./result-dev
/nix/store/p4dj9jdfzyi2rj0d0zfh5c9ql08vfwj3-onnxruntime-1.0.0-dev         42.4M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72315
base-commit: 01c7499c7739d12b73a2e0f05875d8465fe4d755
