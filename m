From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Pantheon updates 2019-11-25
Date: Tue, 26 Nov 2019 03:44:42 +0000
Message-ID: <74243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74243
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Aside from the updates this mainly changes how I'm handling gsettings schemas in the switchboard plugs. Instead of using hardcode patches, we're now going to create the appropriate wrapper in `wrapper.nix` by making `switchboard-with-plugs` having all `buildInputs` of the plugs and the plugs themselves in `buildInputs`. We then run the glib setup hook and execute wrapGAppsHook normally.
This is a similar idea to what was happening in `wingpanel`, just executed better.

I choose this route because I cannot generate semantic patches like we've done with Coccinelle, and that's entirely because they're in Vala and not C. (which is a ++ in my opinion).
I won't have to hold a bunch of downstream patches that I have to resync or rewrite entirely.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74243
base-commit: 15951cba08652a724c06c7ad4215b5aea8ede211
