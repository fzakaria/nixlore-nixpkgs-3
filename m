From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Tue, 08 May 2018 21:50:59 +0000
Message-ID: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

My friends develop on macs and run what they develop on kubernetes.  I couldn't get any other minikube drivers to work on our machines.  minikube v0.26.1 adds hyperkit as a supported driver (apparently it will be the recommended one soon), and I was able to get it to work.

This PR should be treated very skeptically, because it's technically adding a broken feature: minikube refuses to run the driver unless it has the setuid flag.  I tried patching out that check, but it seems that only binaries with that flag can successfully communicate with vmnet.  If you don't run `chmod u+s $storepath/bin/docker-machine-driver-hyperkit`, you can't use it.

I don't mind running that command, but I don't know if it's right to put something like this in nixpkgs.  Is there a good non-NixOS approach to things like this?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ~[ ] NixOS~
   - [x] macOS
   - ~[ ] other Linux distributions~
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- ~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40188
base-commit: 951e9099c045e1ed37dfb06879411d01b3c69733
