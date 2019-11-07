From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sclack: init at unstable-2019-07-15
Date: Thu, 07 Nov 2019 19:22:56 +0000
Message-ID: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#59900 -- add sclack package
Stumbled across this issue and hadn't heard of sclack before.
Works pretty well, especially compared to e.g. slack-term.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

___

## TODO
- [ ]  config.json
  - I'm just copying over the default config.json, is this enough? Or should this have a module with `extraConfig`, etc?  Maybe configuring this option could be deferred to home-manager, etc.
- [ ] Mac Support
  - While `urwid` lists support for linux and darwin, `urwid_readline` only lists support for linux.  Can a darwin user confirm whether this works on mac?
- [ ] app.py
  - Is there a cleaner way to install the executable (vs moving `app.py` to `sclack`)?
- [ ] asyncio
  - @exarkun recommended filing a bug upstream since `asyncio` should be a conditional dependency.  Which is still odd to me as the repo requires 3.4+ anyway...  Should I block on that and leave my workaround in if the author declines? Or is there a better way to handle it here, anyway?
- [x] emoji
  - ~~emoji don't seem to work right away, do we need to do something with fontconfig, or at least provide a font option, etc?~~ This seems to be the case for only a few emoji, e.g. :man_shrugging:, most emoji seem to work fine.
  - [sclack - Nerd Fonts](https://github.com/haskellcamargo/sclack#nerd-fonts)

I think that's it, but I'm happy to address anything else I missed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72994
base-commit: 9bae9409ac3683c97fbec4936df0f412f68e91e6
