From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/manual: rename "Configuration Syntax" section to "Options Management" [WIP]
Date: Fri, 15 Mar 2019 00:26:48 +0000
Message-ID: <57675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57675
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current sections under _Section II: Configuration_ of the NixOS Manual are as follows:
```
5. Configuration Syntax
    5.1. NixOS Configuration File
    5.2. Abstractions
    5.3. Modularity
    5.4. Syntax Summary
6. Package Management
    6.1. Declarative Package Management
        6.1.1. Customising Packages
        6.1.2. Adding Custom Packages
    6.2. Ad-Hoc Package Management
7. User Management
8. [...]
```
I propose changing the title of the "Configuration Syntax" section to "Options Management."

Although renaming the section involves some minor changes to its contents, this should make its contents much more easily discovered by new users of NixOS reading the Table of Contents.

In addition to better matching the contents of the section, it would allow for new sub-sections to be made in the future to further document the options management process, since the currently-named "Configuration Syntax" section is the best place in the manual to do so.

The reason for proposing this is https://github.com/nixos/nixpkgs/issues/49899: better document `nixos-options`. If we rename this section, it would allow us to, in the future, add a subsection to specifically document accessing option values, among other things.

Most of the contents for a hypothetical "Accessing Option Values" section values is already written, found in [5.3 Modularity]. A dedicated section in the future would allow for further elaboration along with being more discoverable for readers who have not read the manual from start to finish (i.e. most, if not all, non-advanced users of NixOS, I assume).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Since this is a non-minor change, I assume that I will likely have to make some changes based on feedback, assuming this is eligible for being merged at all. Because of this, I marked the title with `[WIP]`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57675
base-commit: 2e76e35df6b3e3499339c45873564fe7f96ee370
