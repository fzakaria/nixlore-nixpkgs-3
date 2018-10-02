From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains: add libnotify to wrapper to enable notifications
Date: Tue, 02 Oct 2018 09:47:51 +0000
Message-ID: <47656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47656
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

System notifications weren't available in the corresponding menu. Also, the log showed:
```
ntellij.ui.SystemNotifications - Unable to load library 'libnotify.so.4': Native library (linux-x86-64/libnotify.so.4) not found in resource path (/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/bootstrap.jar:/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/extensions.jar:/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/util.jar:/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/jdom.jar:/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/log4j.jar:/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/trove4j.jar:/nix/store/qqsvlbrn6k6drb9bhd85zx1jv2fgp147-idea-community-2018.2.2/idea-community-2018.2.2/lib/jna.jar:/nix/store/llz3210kc2fmidfizx68k0hl8qzb5nzp-jetbrainsjdk-152b1248.6/lib/tools.jar)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47656
base-commit: 2c9265c95075170ad210ed5635ecffcd36db6b84
