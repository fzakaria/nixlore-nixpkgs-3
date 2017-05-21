From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lightdm: allow cursor theme customisation. [WIP]
Date: Sun, 21 May 2017 18:10:10 +0000
Message-ID: <25974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25974
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allow customisation of cursor theme (both theme and cursor size as well) in lightdm's gtk greeter.
With this change one can configure both the greeter and the desktop environment to have a consistent cursor theme. Also comes handy on a hidpi display where lightdm by default was using tiny cursor size.

This is both work in progress as well as a request for feedback to see whether there is interest in those changes.

In terms of things that would still need to be done: I would like to make the new settings optional so they don't affect existing setups unless users explicitly opt in.

Also to note - outside of changes to the nixos module itself this PR includes [a patch to lightdm's sources](https://github.com/NixOS/nixpkgs/compare/master...pbogdan:lightdm?expand=1#diff-936b708c2703c3e4cee18d748a2e167f)

Perhaps there is a less invasive way to accomplish what this PR is trying to do in which case I would like to hear about it 😄 

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25974
base-commit: daa65527c6be5e04467511145bbac4a8baa26595
