From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Sat, 03 Mar 2018 14:20:04 +0000
Message-ID: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Well, who doesn't want AI on your NixOS machine?

This is *VERY* much WIP but let's get it out there as soon as possible.

What works:

1. The services can be run manually or using the systemd services
2. Everything comes up (and doesn't crash) when run inside a VM using ```nixos-rebuild build-vm```.

But I don't *actually* know if it works, because there are a number of things that need to be fixed first:

1. We need to handle how to run a pulseaudio instance when it's not running inside the user session
2. All the python packages need to be separated out into their own packages
3. Tests need to be enabled for the various packages (I just disabled them if they were causing problems)
4. Mycroft itself has 2 failing tests - I haven't looked at all at why that isn't working
5. The skill script (msm) is borked (and not in the right place)
6. Need to figure out a way to have skills that are preloaded merged with skills dynamically installed - probably unionfs
7. Enclouse daemon isn't working

Cc: @dotlambda @bjornfor

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36248
base-commit: 6fa864ed7fb5309c6386f47b994c08f123abe032
