From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Awesome search
Date: Fri, 29 Dec 2017 15:13:26 +0000
Message-ID: <33169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33169
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Issue #14164 is about `$LD_LIBRARY_PATH` being set & inherited from processes spawned from awesome. This change reduces the number of environment variables that are set when starting awesome by instead using some awesome-specific command line arguments.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested using `services.xserver.windowManager.awesome.luaModules = [ pkgs.luaPackages.luaposix ];` (second commit) and by testing that awesome still starts (first commit; i.e. it still finds LGI).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33169
base-commit: 40a3d775a5887ccc944d009032f70f0dd2b891f7
