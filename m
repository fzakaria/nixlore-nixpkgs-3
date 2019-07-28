From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bukubrow: 2.4.0 -> 5.0.0
Date: Sun, 28 Jul 2019 01:50:20 +0000
Message-ID: <65489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65489
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Seems like this hasn't been touched in a while? Unfortunately it [tries to be smart](https://github.com/SamHH/bukubrow-host/blob/v5.0.0/src/hosts/installer.rs) and generates the [json](https://github.com/SamHH/bukubrow-host/blob/v5.0.0/src/hosts/targets/firefox.rs) on-demand and [guesses where it should go](https://github.com/SamHH/bukubrow-host/blob/v5.0.0/src/hosts/paths.rs) and I'm not even going to begin to try using that in the build so I've just included the files themselves. Could use `toJSON` instead if anyone wants it to be fancy I guess?

Not entirely sure about the chromium path, chrome docs say to use /etc/chromium but I've only tested with firefox.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65489
base-commit: 8e814a802bfecb9b53acd89b03c4cca0588eddce
