From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unbound: Fix CVE-2017-15105
Date: Sun, 21 Jan 2018 18:19:21 +0000
Message-ID: <34114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34114
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was looking at unbound and discovered it has a [CVE](https://unbound.net/downloads/CVE-2017-15105.txt) for which nixpkgs does not have a patch.

Upstream [ships a patch](https://unbound.net/downloads/patch_cve_2017_15105.diff) for 1.6.7 but it failed to apply, so I have `wget unbound-1.6.7.tgz && tar x && git init && patch && git diff` to generate a patch. There is also a new version(1.6.8) of unbound, [looks like](https://gist.github.com/corpix/29e568bf5eda455d263a9b6978cf1841) it was shiped just to fix this CVE so I have two commits:

1) patch 1.6.7
2) update to 1.6.8

Probably they should be squashed, what should I do?

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34114
base-commit: a0f8e3a30c971d6bec2eb68f1e3afe4284d8445c
