From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Lua updater update :)
Date: Tue, 04 Jun 2019 10:21:58 +0000
Message-ID: <62654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62654
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by @dtzWill work on improving luarocks-nix and because I wanted to move some packages to the generated ones, I've done some cleanup first (will convert the packages in a follow up PR).

To sum up:
- bumps luarocks-nix fixing some indentation issues, stop crashing upon missing package description, also saves test dependencies (new addition in luarocks rockspec format 3). There seems to be a slight indent regression on the fetchFromGit aspect but that part is ugly anyway and I am looking forward to a replacement anyway.
- allows to specify a target interpreter. For isntance when trying to generate "digestif" (a latex LSP server) that works only for lua5.3, the current script won't work because it is launched with the interpreter 5.2. Luarocks allows to pass --lua-dir to specify an alternate target lua which is what I use.
- use `--server-only` instead of `--server` . I realized luarocks would sometimes fetch an update from a different server than the one that I specified :s this should make the script faster as well as more deterministic
- Now that luarocks-nix supports rockspec, some server constraints (basically pointing at my own manifest on luarocks.org) become unnecessary and can now point at the official version. I plan to remove some others in a follow up PR.
- the update script would fail with no argument without displaying the help. Fixed.

I regenerated the generated-packages.csv which bumps the nvim client, luassert and luv. @dtzWill could you check the luv update please ?

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62654
base-commit: 2b1eabc14507be020d52c2ecb08da7a0f217a82f
