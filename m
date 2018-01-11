From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-manager: add gobjectIntrospection to nativeBuildInputs
Date: Thu, 11 Jan 2018 19:13:55 +0000
Message-ID: <33754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33754
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another package broken by removal of `gobjectIntrospection` from `propagatedBuildInputs` of `atk` (6bbec17d44d700c9d847a486b6168b2ea57e7350).

This is similar to ea595a0fbfeef0585f4f44ab5173e88018bf0d10, 5350b0f6694fe1aa3f0d8d2523d8301382f72ae5, 2a1425d8b7504572dbceb69e851aa27f05b4fc34, d99321cf68a2b200112f384f311de2c1f87d39d8, etc.

###### Motivation for this change

Without this, `virt-manager` fails to start with this error:
```
Traceback (most recent call last):
  File "/nix/store/5fvw5w6bykry9yqnz0wfrn39s7x3fhcx-virt-manager-1.4.3/share/virt-manager/virt-manager", line 32, in <module>
    gi.require_version('LibvirtGLib', '1.0')
  File "/nix/store/p6fnhmmvr28ziv19c37hr9n6vkcy25an-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/__init__.py", line 130, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace LibvirtGLib not available
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33754
base-commit: b6c696cc6fcacf04d3f99c632b066f7dac9114bb
