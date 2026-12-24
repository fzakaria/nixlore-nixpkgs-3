From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: apx
Date: Thu, 24 Dec 2026 11:44:46 +0000
Message-ID: <606868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606868
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

1b133afd5a9591a561795907161fd8448cc75422

### Introduction

Building **apx** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A apx && nix-build '<nixpkgs>' -A apx --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#apx && nix build nixpkgs#apx --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A apx)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#apx)
```
### Diffoscope log
```console
--- /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2
+++ /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2.check
│   --- /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2/share
├── +++ /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2.check/share
│ │   --- /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2/share/fish
│ ├── +++ /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2.check/share/fish
│ │ │   --- /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2/share/fish/vendor_completions.d
│ │ ├── +++ /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2.check/share/fish/vendor_completions.d
│ │ │ │   --- /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2/share/fish/vendor_completions.d/apx.fish
│ │ │ ├── +++ /nix/store/gi9gimw4f3pyvqv8b7jlylk35bvq1c92-apx-3.1.2.check/share/fish/vendor_completions.d/apx.fish
│ │ │ │┄ Ordering differences only
│ │ │ │ @@ -1,81 +1,81 @@
│ │ │ │  complete -c apx -f
│ │ │ │
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from ' -a stacks -d 'pr:apx.cmd.stacks'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from stacks' -a rm -d 'pr:apx.cmd.stacks.rm'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from stacks rm' -l name -s n -d 'pr:apx.cmd.stacks.rm.options.name'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from stacks rm' -l force -s f -d 'pr:apx.cmd.stacks.rm.options.force'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks' -a export -d 'pr:apx.cmd.stacks.export'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from stacks export' -l output -s o -d 'pr:apx.cmd.stacks.export.options.output'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks export' -l name -s n -d 'pr:apx.cmd.stacks.export.options.name'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from stacks export' -l output -s o -d 'pr:apx.cmd.stacks.export.options.output'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks' -a import -d 'pr:apx.cmd.stacks.import'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks import' -l input -s i -d 'pr:apx.cmd.stacks.import.options.input'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks' -a list -d 'pr:apx.cmd.stacks.list'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks list' -l json -s j -d 'pr:apx.cmd.stacks.list.options.json'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks' -a show -d 'pr:apx.cmd.stacks.show'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks' -a new -d 'pr:apx.cmd.stacks.new'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from stacks new' -l no-prompt -s y -d 'pr:apx.cmd.stacks.new.options.noPrompt'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks new' -l name -s n -d 'pr:apx.cmd.stacks.new.options.name'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks new' -l base -s b -d 'pr:apx.cmd.stacks.new.options.base'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks new' -l packages -s p -d 'pr:apx.cmd.stacks.new.options.packages'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks new' -l pkg-manager -s k -d 'pr:apx.cmd.stacks.new.options.pkgManager'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from stacks new' -l no-prompt -s y -d 'pr:apx.cmd.stacks.new.options.noPrompt'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks' -a update -d 'pr:apx.cmd.stacks.update'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks update' -l no-prompt -s y -d 'pr:apx.cmd.stacks.update.options.noPrompt'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks update' -l name -s n -d 'pr:apx.cmd.stacks.update.options.name'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks update' -l base -s b -d 'pr:apx.cmd.stacks.update.options.base'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks update' -l packages -s p -d 'pr:apx.cmd.stacks.update.options.packages'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from stacks update' -l pkg-manager -s k -d 'pr:apx.cmd.stacks.update.options.pkgManager'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from stacks' -a rm -d 'pr:apx.cmd.stacks.rm'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from stacks rm' -l name -s n -d 'pr:apx.cmd.stacks.rm.options.name'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from stacks rm' -l force -s f -d 'pr:apx.cmd.stacks.rm.options.force'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from ' -a subsystems -d 'pr:apx.cmd.subsystems'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems' -a rm -d 'pr:apx.cmd.subsystems.rm'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems rm' -l name -s n -d 'pr:apx.cmd.subsystem.rm.options.name'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems rm' -l force -s f -d 'pr:apx.cmd.subsystem.rm.options.force'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems' -a reset -d 'pr:apx.cmd.subsystems.reset'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems reset' -l name -s n -d 'pr:apx.cmd.subsystem.reset.options.name'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems reset' -l force -s f -d 'pr:apx.cmd.subsystem.reset.options.force'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from subsystems' -a list -d 'pr:apx.cmd.subsystems.list'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from subsystems list' -l json -s j -d 'pr:apx.cmd.subsystem.list.options.json'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from subsystems' -a new -d 'pr:apx.cmd.subsystems.new'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems new' -l stack -s s -d 'pr:apx.cmd.subsystem.new.options.stack'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from subsystems new' -l name -s n -d 'pr:apx.cmd.subsystem.new.options.name'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from subsystems new' -l home -s H -d 'pr:apx.cmd.subsystem.new.options.home'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from subsystems new' -l init -s i -d 'pr:apx.cmd.subsystem.new.options.init'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from subsystems new' -l stack -s s -d 'pr:apx.cmd.subsystem.new.options.stack'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems' -a rm -d 'pr:apx.cmd.subsystems.rm'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems rm' -l name -s n -d 'pr:apx.cmd.subsystem.rm.options.name'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems rm' -l force -s f -d 'pr:apx.cmd.subsystem.rm.options.force'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems' -a reset -d 'pr:apx.cmd.subsystems.reset'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems reset' -l name -s n -d 'pr:apx.cmd.subsystem.reset.options.name'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from subsystems reset' -l force -s f -d 'pr:apx.cmd.subsystem.reset.options.force'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from ' -a pkgmanagers -d 'pr:apx.cmd.pkgmanagers'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a list -d 'pr:apx.cmd.pkgmanagers.list'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers list' -l json -s j -d 'pr:apx.cmd.pkgmanagers.list.options.json'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a show -d 'pr:apx.cmd.pkgmanagers.show'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a new -d 'pr:apx.cmd.pkgmanagers.new'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l search -s s -d 'pr:apx.cmd.pkgmanagers.new.options.search'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l no-prompt -s y -d 'pr:apx.cmd.pkgmanagers.new.options.noPrompt'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l name -s n -d 'pr:apx.cmd.pkgmanagers.new.options.name'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l install -s i -d 'pr:apx.cmd.pkgmanagers.new.options.install'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l show -s w -d 'pr:apx.cmd.pkgmanagers.new.options.show'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l remove -s r -d 'pr:apx.cmd.pkgmanagers.new.options.remove'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l update -s u -d 'pr:apx.cmd.pkgmanagers.new.options.update'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l upgrade -s U -d 'pr:apx.cmd.pkgmanagers.new.options.upgrade'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l name -s n -d 'pr:apx.cmd.pkgmanagers.new.options.name'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l need-sudo -s S -d 'pr:apx.cmd.pkgmanagers.new.options.needSudo'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l install -s i -d 'pr:apx.cmd.pkgmanagers.new.options.install'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l purge -s p -d 'pr:apx.cmd.pkgmanagers.new.options.purge'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l search -s s -d 'pr:apx.cmd.pkgmanagers.new.options.search'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l show -s w -d 'pr:apx.cmd.pkgmanagers.new.options.show'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l no-prompt -s y -d 'pr:apx.cmd.pkgmanagers.new.options.noPrompt'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l autoremove -s a -d 'pr:apx.cmd.pkgmanagers.new.options.autoremove'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l clean -s c -d 'pr:apx.cmd.pkgmanagers.new.options.clean'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l list -s l -d 'pr:apx.cmd.pkgmanagers.new.options.list'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l purge -s p -d 'pr:apx.cmd.pkgmanagers.new.options.purge'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers new' -l remove -s r -d 'pr:apx.cmd.pkgmanagers.new.options.remove'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a rm -d 'pr:apx.cmd.pkgmanagers.rm'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers rm' -l name -s n -d 'pr:apx.cmd.pkgmanagers.rm.options.name'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers rm' -l force -s f -d 'pr:apx.cmd.pkgmanagers.rm.options.force'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a export -d 'pr:apx.cmd.pkgmanagers.export'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers export' -l name -s n -d 'pr:apx.cmd.pkgmanagers.export.options.name'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers export' -l output -s o -d 'pr:apx.cmd.pkgmanagers.export.options.output'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a import -d 'pr:apx.cmd.pkgmanagers.import'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers import' -l input -s i -d 'pr:apx.cmd.pkgmanagers.import.options.input'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a update -d 'pr:apx.cmd.pkgmanagers.update'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l name -s n -d 'pr:apx.cmd.pkgmanagers.new.options.name'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l need-sudo -s S -d 'pr:apx.cmd.pkgmanagers.new.options.needSudo'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l autoremove -s a -d 'pr:apx.cmd.pkgmanagers.new.options.autoremove'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l list -s l -d 'pr:apx.cmd.pkgmanagers.new.options.list'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l search -s s -d 'pr:apx.cmd.pkgmanagers.new.options.search'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l update -s u -d 'pr:apx.cmd.pkgmanagers.new.options.update'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l clean -s c -d 'pr:apx.cmd.pkgmanagers.new.options.clean'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l install -s i -d 'pr:apx.cmd.pkgmanagers.new.options.install'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l purge -s p -d 'pr:apx.cmd.pkgmanagers.new.options.purge'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l search -s s -d 'pr:apx.cmd.pkgmanagers.new.options.search'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l update -s u -d 'pr:apx.cmd.pkgmanagers.new.options.update'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l name -s n -d 'pr:apx.cmd.pkgmanagers.new.options.name'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l list -s l -d 'pr:apx.cmd.pkgmanagers.new.options.list'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l remove -s r -d 'pr:apx.cmd.pkgmanagers.new.options.remove'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l show -s w -d 'pr:apx.cmd.pkgmanagers.new.options.show'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l upgrade -s U -d 'pr:apx.cmd.pkgmanagers.new.options.upgrade'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l no-prompt -s y -d 'pr:apx.cmd.pkgmanagers.new.options.noPrompt'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l need-sudo -s S -d 'pr:apx.cmd.pkgmanagers.new.options.needSudo'
│ │ │ │ +complete -c apx -n '__fish_seen_subcommand_from pkgmanagers update' -l autoremove -s a -d 'pr:apx.cmd.pkgmanagers.new.options.autoremove'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a list -d 'pr:apx.cmd.pkgmanagers.list'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers list' -l json -s j -d 'pr:apx.cmd.pkgmanagers.list.options.json'
│ │ │ │ -complete -c apx -n '__fish_seen_subcommand_from pkgmanagers' -a show -d 'pr:apx.cmd.pkgmanagers.show'
│ │ │ │  complete -c apx -n '__fish_seen_subcommand_from ' -a man -d 'Generate man page'
```
### Notify maintainers

@masrlinu

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606868
