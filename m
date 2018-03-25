From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tlspool: 20170123 -> 20180227 and fix (for 18.03 release)
Date: Sun, 25 Mar 2018 17:15:28 +0000
Message-ID: <37778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37778
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Was failing on hydra (https://hydra.nixos.org/job/nixos/release-18.03/nixpkgs.tlspool.x86_64-linux), so this should be cherry-picked to the 18.03 branch. I updated it, removed unnecessary dependencies and patches that aren't needed anymore. I kept all header files as they were before to keep it backwards compatible. Binaries are now in $out/bin too in addition to $out/sbin (changed in upstream I'm pretty sure). Updated the license too (see https://github.com/arpa2/tlspool/blob/master/LICENSE-DAEMON.MD).

I tested a couple binaries without problems (although I'm not sure what this package even does).

Ping @qknight

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37778
base-commit: 362fbc514a92178008d43ad4281d40f32ad2a013
