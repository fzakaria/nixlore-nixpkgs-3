From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Wed, 10 Jul 2019 00:49:36 +0000
Message-ID: <64551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Noticed the pyproj package was in a "invalid" state according to repology. So I updated it and it's dependent libray.

EDIT:
This turned into bumping proj and fixing all the downstream packages ;(

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

it's a big boi, now that it has the proj package in it's closure
```
$ nix path-info -Sh ./result
/nix/store/i4bzqhpkzfd82sqj082xb56k85ygl6k1-python3.7-pyproj-2.2.1       170.4M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64551
base-commit: 1a10f17cf620907ab62ad6695810a038cf97fa6d
