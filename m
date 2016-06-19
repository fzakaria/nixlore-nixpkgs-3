From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ddclient service: use `environment.etc`
Date: Sun, 19 Jun 2016 20:52:35 +0000
Message-ID: <16352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16352
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To get rid of the

```
WARNING:  file /nix/store/6hbfyxrh0aywhg7lia3x9nfi2pliprlx-ddclient.conf: file /nix/store/6hbfyxrh0aywhg7lia3x9nfi2pliprlx-ddclient.conf must be accessible only by its owner.
```

nagging that ends up in the ddclient log.
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The ddclient daemon requires that the configuration file is only
accessible by the ddclient user. This since it typically contains login
information.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16352
base-commit: cbb0effa6ed766c5dcc372aba82f0039060f578c
