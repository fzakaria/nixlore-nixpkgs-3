From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] silicon: init at 0.3.0
Date: Thu, 30 Jan 2020 00:38:43 +0000
Message-ID: <78795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78795
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Silicon](https://github.com/Aloxaf/silicon) is similar to [carbon](https://carbon.now.sh), but works offline, and even supports the Nix expression language.
``` bash
cat nixpkgs/pkgs/tools/misc/silicon/default.nix | silicon -l nix --output /tmp/silicon.nix.png
```
![silicon nix](https://user-images.githubusercontent.com/1847524/73409647-e40ce280-42cd-11ea-9a33-beb4c77ed05d.png)

###### Things done
Can anybody confirm whether this works on Darwin?

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78795
base-commit: be62b78780f454fecb5c4ac0835f10d969bfb5f8
