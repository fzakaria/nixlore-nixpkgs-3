From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minikube: Add vmnet as buildInput on darwin
Date: Sun, 19 Nov 2017 15:32:28 +0000
Message-ID: <31830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31830
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix https://github.com/NixOS/nixpkgs/issues/30133.

###### Motivation for this change

Just upgraded minikube on my darwin box and ran into #30133. When comparing to the xhyve derivation I found that the build input vmnet was not declared and gave it a shot. This did the trick for me and allowed me be build the current minikube on my darwin box.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS (`nix-build -A minikube --argstr system x86_64-linux`, did only fetch binaries)
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files `result-bin/bin/minikube`
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31830
base-commit: cfd3e8f48f2e846cc07470b82fbba004fa16be82
