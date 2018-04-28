From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Polybar: make call to i3 pure
Date: Sat, 28 Apr 2018 14:08:17 +0000
Message-ID: <39653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39653
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As noted in https://github.com/rycee/home-manager/issues/206#issuecomment-364432110, "polybar  [uses](https://github.com/jaagr/polybar/blob/d8414c6ec547b58c9ec05db1db46509847f09380/src/modules/i3.cpp#L17) i3ipc to communicate with i3. Error appears since i3ipc::get_socketpath simply [calls](https://github.com/drmgc/i3ipcpp/blob/f4d143a3fa93518f5750dec51180f4af0f25be66/src/ipc.cpp#L256) i3 executable to get the socket path."

This PR makes the call to i3 pure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/39653
base-commit: d79609ac93662396064454d9f67431ce2b80ca66
