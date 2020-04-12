From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 1password: 0.7.0 -> 0.9.4
Date: Sun, 12 Apr 2020 13:40:56 +0000
Message-ID: <85077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85077
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Things done
Update 1password to [version 0.9.4](https://app-updates.agilebits.com/product_history/CLI).
The Darwin version comes as a `.pkg` file instead of a zip as previously, I wasn't quite sure how to deal with this, so i used [this](https://github.com/NixOS/nixpkgs/blob/2059bf9e39bef62e9386291e1041371bdd8036ab/pkgs/development/python-modules/gurobipy/darwin.nix#L14) as a reference. Seems to work well as `file` recognizes it as an `Mach-O 64-bit x86_64 executable`. I unfortunately do not have a Mac or i686-linux machine to test, but the x86_64-linux version works perfectly. Also switched to `autoPatchelfHook` for the Linux version. Apologies if something is not right, I'm quite a beginner at this.

Would really appreciate it if someone with a Darwin machine could test.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85077
base-commit: 681db603640dac395b0f76eb666f39019457131b
