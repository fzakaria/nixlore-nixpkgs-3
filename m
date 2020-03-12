From: "treffynnon" <treffynnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [vscode]: systemd in runtimeDependencies breaks Darwin support
Date: Thu, 12 Mar 2020 03:08:15 +0000
Message-ID: <82378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82378
X-GitHub-Login: treffynnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

With commit https://github.com/NixOS/nixpkgs/commit/40d7ce78281319631feceac6e0579a6d01b76b33 by @domenkozar a `runtimeDependencies` requirement on `systemd` was introduced that is incompatible with Darwin systems.

```nix
runtimeDependencies = [ systemd.lib fontconfig.lib ];
```

**To Reproduce**
Steps to reproduce the behavior:
1. Enable `vscode` in `configuration.nix`
2. Rebuild the system
3. You get a cryptic error, but with `--show-trace` you can see that `vscode` is the culprit hidden in the output:

```
~/.nixpkgs 
└─λ. TERM=xterm darwin-rebuild switch --show-trace
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'darwin-system-20.09pre216412.04d6123309f+darwin4.0000000' at /nix/store/rg7qrkd66f1wmx95zr0mrrjagrldrvjc-darwin/darwin/modules/system/default.nix:74:7:
while evaluating the attribute 'activationScripts.script.text' at undefined position:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `system.activationScripts.script.text':
while evaluating the attribute 'mergedValue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:28, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:17:
while evaluating definitions from `/nix/store/rg7qrkd66f1wmx95zr0mrrjagrldrvjc-darwin/darwin/modules/system/activation-scripts.nix':
while evaluating 'dischargeProperties' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:464:25, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:392:137:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:277:44:
while evaluating the attribute 'activationScripts.postActivation.text' at undefined position:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `system.activationScripts.postActivation.text':
while evaluating the attribute 'mergedValue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:28, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:17:
while evaluating definitions from `/Users/simon/.nix-defexpr/channels/home-manager/nix-darwin':
while evaluating 'dischargeProperties' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:464:25, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:392:137:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:277:44:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /Users/simon/.nix-defexpr/channels/home-manager/nix-darwin/default.nix:66:56, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/attrsets.nix:234:16:
while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'home-manager-files' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /Users/simon/.nix-defexpr/channels/home-manager/modules/files.nix:294:28, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/attrsets.nix:234:16:
while evaluating 'sourceStorePath' at /Users/simon/.nix-defexpr/channels/home-manager/modules/files.nix:17:21, called from /Users/simon/.nix-defexpr/channels/home-manager/modules/files.nix:295:25:
while evaluating the attribute 'source' at undefined position:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `home-manager.users.simon.home.file.fish/config.fish.source':
while evaluating the attribute 'mergedValue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:28, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:17:
while evaluating definitions from `/Users/simon/.nix-defexpr/channels/home-manager/modules/files.nix':
while evaluating 'dischargeProperties' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:464:25, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:392:137:
while evaluating the attribute 'condition' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:549:14:
while evaluating the attribute 'text' at undefined position:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `home-manager.users.simon.home.file.fish/config.fish.text':
while evaluating the attribute 'mergedValue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:28, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:17:
while evaluating definitions from `/Users/simon/.nix-defexpr/channels/home-manager/modules/misc/xdg.nix':
while evaluating 'dischargeProperties' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:464:25, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:392:137:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:277:44:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `home-manager.users.simon.xdg.configFile.fish/config.fish.text':
while evaluating the attribute 'mergedValue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:28, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:391:17:
while evaluating definitions from `/Users/simon/.nix-defexpr/channels/home-manager/modules/programs/fish.nix':
while evaluating 'dischargeProperties' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:464:25, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:392:137:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:277:44:
while evaluating the attribute 'home.profileDirectory' at undefined position:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `home-manager.users.simon.home.profileDirectory':
while evaluating the attribute 'mergedValue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:411:5:
while evaluating anonymous function at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:413:22, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:413:9:
while evaluating 'check' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/types.nix:251:15, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/lib/modules.nix:414:14:
while evaluating the attribute 'passAsFile' of the derivation 'home-manager-path' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'vscode-with-extensions-1.42.1' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'runtimeDependencies' of the derivation 'vscode-1.42.1' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'handled' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/stdenv/generic/check-meta.nix:251:7:
while evaluating 'handleEvalIssue' at /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/stdenv/generic/check-meta.nix:147:38, called from /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/stdenv/generic/check-meta.nix:252:14:
Package ‘systemd-243.7’ in /nix/store/wdfm3lqs6gdv3na6jrn4dvmbihzcr1qn-nixpkgs-20.09pre216412.04d6123309f/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:262 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```

**Expected behavior**
`vscode` installs without incident.

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(simon): `"darwin, home-manager-19.09, nixos-20.09pre215947.82b54d49066, nixpkgs-20.09pre216412.04d6123309f"`
 - nixpkgs: `/Users/simon/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82378
