From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slack: 2.5.2 -> 2.6.2
Date: Sat, 03 Jun 2017 22:56:43 +0000
Message-ID: <26366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26366
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added libxcb as a dependency. Without it, 2.6.2 crashes on launch:

    $ slack
    slack: error while loading shared libraries: libxcb.so.1: cannot open
    shared object file: No such file or directory

###### Motivation for this change

[Various fixes.](https://slack-files.com/T12KS1G65-F3QT9B7DJ-c285b109a3)

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26366
base-commit: 0011f9065a1ad1da4db67bec8d535d91b0a78fba
