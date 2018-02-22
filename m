From: "velovix" <velovix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] go: 1.9.3 -> 1.10
Date: Thu, 22 Feb 2018 04:09:40 +0000
Message-ID: <35311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35311
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Go 1.10 has been released.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I had to keep Kubernetes using Go 1.9 because the latest stable release doesn't seem to support 1.10.

cloudfoundry-cli seems to refer to Go 1.9 even when using 1.10 for some reason, so I've bumped it down to 1.9 for now. Perhaps someone more versed in the Nix expression language could help me debug this. The error I get is the following:
```
output ‘/nix/store/a20l7zj2qxr21drd64xhi7xyb8q2apvm-cloudfoundry-cli-6.32.0’ is not allowed to refer to path ‘/nix/store/bwznrnxvnky47w44sd7l3y9ssyxfpgyd-go-1.9.4’
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35311
base-commit: 41ce36b7eae57c373798701f4b22b0a88e100d88
