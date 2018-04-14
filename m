From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rdnssd: fix service
Date: Sat, 14 Apr 2018 17:52:25 +0000
Message-ID: <38944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38944
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rdnssd did not start properly in 18.03:

  Starting RDNSS daemon...
  rdnssd.service: Permission denied while opening PID file or unsafe symlink chain: /run/rdnssd/rdnssd.pid
  rdnssd.service: Start operation timed out. Terminating.
  rdnssd.service: Failed with result 'timeout'.
  Failed to start RDNSS daemon.

Leaving /run/rdnssd owned by root and moving resolv.conf into a separate
subdir owned by rdnssd fixes this.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38944
base-commit: 997ead8ad0f3bded53c71ada0ab2d0a8c86a4b4c
