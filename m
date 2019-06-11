From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.cmd2_8: remove
Date: Tue, 11 Jun 2019 21:11:59 +0000
Message-ID: <62998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62998
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'm not sure what to do about this one - alongside the up-to-date version of  `pythonPackages.cmd2` we also have `pythonPackages.cmd2_8` (0.8.0). It seems we've been keeping this for python 2.7 (see commit message 65b15ba6a96760125cc3984893f587af1ffacaac), and indeed `cmd2` actually supports py2.7 right up to 0.8.6 (https://github.com/python-cmd2/cmd2/blob/master/CHANGELOG.md#085-april-15-2018).

But unfortunately the recent bump of `pyparsing` from 2.3.0 to 2.3.1 (c78bf91587a4692cc852c004866e83fdb7020f53) broke even 0.8.6's tests (probably because of https://github.com/pyparsing/pyparsing/blob/2809cc975277e5b8c9160e1bac903d414eab305d/CHANGES#L100). So we'd either have to disable more tests than I'd like or maintain an old version of `pyparsing` too. And seeing as there don't actually seem to be any in-tree reverse dependencies of `cmd2_8`, it seems most sensible to just remove it - we can't go on offering a whole parallel package selection for 2.7...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62998
base-commit: da6a07817ec4ebf47fbeeb2761f709965becb04f
