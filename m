From: "nornagon" <nornagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shairport-sync: don't daemonize
Date: Thu, 20 Dec 2018 06:40:12 +0000
Message-ID: <52554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52554
X-GitHub-Login: nornagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As is, the shairport-sync service immediately exits after boot with the following message:
```
Dec 19 22:26:25 nixos shairport-sync[11226]: shutdown requested...
```
It looks like this is emitted when shairport-sync receives SIGINT or SIGTERM. My guess is that this is coming from systemd, though I don't understand much about the details.

The [upstream systemd unit](https://github.com/mikebrady/shairport-sync/blob/master/scripts/shairport-sync.service.in#L10) doesn't pass `-d`.

Removing `-d` from the arguments list by overriding it in my local configuration fixes the issue.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52554
base-commit: 25eb8419d9d36dcb53f8ff1f3199bd35289ad482
