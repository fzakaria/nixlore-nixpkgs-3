From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tuntox: init at 0.0.8
Date: Mon, 18 Dec 2017 20:53:09 +0000
Message-ID: <32823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add the [tuntox](https://github.com/gjedeer/tuntox) package and a systemd service to set up a server with it. I may also add a tuntox client service in the future, so the server is under the `tuntox.server` namespace

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
  - **This causes the PreStart script to fail!** Any idea why? Maybe I shouldn't create that directory that way, but I couldn't find alternatives.. or maybe `/var` isn't the right place?
    ```
    tuntox.service: Failed at step NAMESPACE spawning /nix/store/wa0c5wzs92ngv7qbsbi0c3dvlxwk2fs0-unit-script/bin/tuntox-pre-start: No such file or directory
    ```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/32823
base-commit: 89e995d215172f3d1dccbb7eb13c2a5703ad1840
