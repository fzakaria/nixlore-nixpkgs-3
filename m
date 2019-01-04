From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib/modules: Add function to create option alias that respects priority
Date: Fri, 04 Jan 2019 10:09:48 +0000
Message-ID: <53397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53397
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This commit adds a function `mkAliasOptionModuleWithPriority`.  This function will make an alias to an existing option and copy over the priority.  (This is in contrast to `mkAliasOptionModule` which does not copy over the priority.)

This functionality is needed for PRs like #53041 (specifically https://github.com/NixOS/nixpkgs/pull/53041#commitcomment-31825338).

Here's the use-case:

There exists an option `powerManagement.cpuFreqGovernor`.  On some systems, this is set in `hardware-configuration.nix` by `nixos-generate-config`:
```nix
{
  powerManagement.cpuFreqGovernor = mkDefault "powersave";
}
```
Note how it gets a low priority.  The end-user (or other modules) should be able to easily override it.

In #53041, I wanted to add options to set the CPU max and min frequency:
```nix
{
  powerManagement.cpufreq.max = 2200000;
  powerManagement.cpufreq.min = 1500000;
}
```
I thought it was silly to have the options called both `powerManagement.cpuFreqGovernor` and `powerManagement.cpufreq.max`, so I renamed `powerManagement.cpuFreqGovernor` to `powerManagement.cpufreq.governor`.  This is fine, but it will break for people that are using `hardware-configuration.nix` generated with an older version of `nixos-generate-config` (since in their config it is called `powerManagement.cpuFreqGovernor`).

In order to accommodate those people, I added the alias `powerManagement.cpuFreqGovernor` to `powerManagement.cpufreq.governor`:
```nix
mkAliasOptionModule [ "powerManagement" "cpuFreqGovernor" ] [ "powerManagement" "cpufreq" "governor" ]
```
This should let people use their older `hardware-configuration.nix` with the `powerManagement.cpuFreqGovernor` option.

However, there is one edge case this doesn't work for.

Imagine that the user has `powerManagement.cpuFreqGovernor` set in `hardware-configuration.nix`:
```nix
{
  powerManagement.cpuFreqGovernor = mkDefault "powersave";
}
```
The user then tries to set `powerManagement.cpufreq.governor` to something else in `configuration.nix`:
```nix
{
  powerManagement.cpufreq.governor = "ondemand";
}
```
This actually will fail.  The user will get an error that `powerManagement.cpufreq.governor` is defined two places (which is true, but the definition in `hardware-configuration.nix` should have low priority).

What's going on here?  Well, the `mkAliasOptionModule` function doesn't actually copy over the priority of the alias option to the normal option.  So to the nix module system, it really does look like `powerManagement.cpufreq.governor` is being set two different places.

This PR adds a function `mkAliasOptionModuleWithPriority` that does correctly(?) copy over the priority from the alias option to the normal option.

Tests have also been added to make sure this is working correctly.

Pinging @Infinisil since he helped a lot with #53041.  Also pinging @edolstra @nbp since they seem to be code-owners of the stuff in `lib/`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53397
base-commit: 4c943d77e2e44bec7eca2688d63f54883fd8c8ab
