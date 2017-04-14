From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dhcpcd service: clear exit code of exitHook
Date: Fri, 14 Apr 2017 21:14:45 +0000
Message-ID: <24909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24909
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The exit code of the dhcpcd exitHook is not zero if openntp is not installed.
This exit code needs to be reset to avoid following error log:

    $ journalctl -n 1 -u dhcpcd
    Apr 14 22:41:26 nixos dhcpcd[836]: script_runreason: /nix/store/b4vb2d9gzcc45c63j945v5zh67q5rg5v-dhcpcd-6.11.5/libexec/dhcpcd-run-hooks: WEXITSTATUS 5

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24909
base-commit: 91d2dc00bb12dc5b3aa51ea5391b7ba12b38269d
