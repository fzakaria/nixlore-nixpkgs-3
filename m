From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan: fix up path for modprobe
Date: Wed, 16 Jan 2019 07:00:16 +0000
Message-ID: <54029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54029
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strongswan uses `modprobe` to load IPSec-related kernel modules.  The full path needs to be specified to `modprobe` for it to be able to be found.

###### Motivation for this change

strongswan is used by the l2tp plugin for NetworkManager, which I am using to connect to a VPN at work.

Without this change, strongswan produces the following error messages in the system log when enabling my VPN:
```
Jan 16 15:54:42 lemu8 NetworkManager[30106]: Starting strongSwan 5.7.1 IPsec [starter]...
Jan 16 15:54:42 lemu8 NetworkManager[30106]: Loading config setup
Jan 16 15:54:42 lemu8 NetworkManager[30106]: Loading conn '1c5abe1b-ebef-4658-8991-563d1d248812'
Jan 16 15:54:42 lemu8 ipsec_starter[30201]: Starting strongSwan 5.7.1 IPsec [starter]...
Jan 16 15:54:42 lemu8 ipsec_starter[30201]: Loading config setup
Jan 16 15:54:42 lemu8 ipsec_starter[30201]: Loading conn '1c5abe1b-ebef-4658-8991-563d1d248812'
Jan 16 15:54:42 lemu8 NetworkManager[30106]: sh: modprobe: command not found
Jan 16 15:54:42 lemu8 NetworkManager[30106]: sh: modprobe: command not found
Jan 16 15:54:42 lemu8 NetworkManager[30106]: sh: modprobe: command not found
Jan 16 15:54:42 lemu8 NetworkManager[30106]: sh: modprobe: command not found
Jan 16 15:54:42 lemu8 NetworkManager[30106]: sh: modprobe: command not found
Jan 16 15:54:42 lemu8 NetworkManager[30106]: found netkey IPsec stack
Jan 16 15:54:42 lemu8 ipsec_starter[30201]: found netkey IPsec stack
Jan 16 15:54:42 lemu8 ipsec_starter[30215]: Attempting to start charon...
```
The line in question is `sh: modprobe: command not found`.  Note that this doesn't appear to cause any problem, but it is nice to not get these error messages in the log.

With this PR, strongswan doesn't produce the `sh: modprobe: command not found` lines.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54029
base-commit: cd29409a4594ce0fbe82e375ae921c1f6d41a7f6
