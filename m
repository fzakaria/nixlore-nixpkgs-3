From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] create_ap: init at 0.4.6
Date: Tue, 15 Jan 2019 20:39:38 +0000
Message-ID: <54000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[create_ap](https://github.com/oblique/create_ap).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Additionally, I've included a systemd service which provides a nix interface to some of the most frequently used configurable options (the other can also be set via `extraConfig`).

I have tested the following:

- AP creation
  - [x] without passphrase
  - [x] with passphrase
  - [x] SHARE_METHOD
    - [x] nat
    - [x] bridge
    - [x] none
  - [ ] ISOLATE_CLIENTS
  - [x] HIDDEN
- dnsmasq-related
  - [x] ETC_HOSTS
  - [x] additional hosts (`-e` flag)
  - [x] MAC_FILTER / MAC_FILTER_ACCEPT
- usage without network manager
  - [x] AP creation (no need to retest all the options above, because `nmcli` is used only to set/unset the unmanaged status)
- other
  - [x] `--list-running` / `--list-clients` / `--stop`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54000
base-commit: 9aea511afe86e0fd3ddbab37befa7a87737f19d3
