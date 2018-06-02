From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Sat, 02 Jun 2018 17:12:24 +0000
Message-ID: <41393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up of https://github.com/NixOS/nixpkgs/pull/12158 @copumpkin . I am looking for comments before polishing as compiling kernels is not especially fast here.

The set is then converted into a string so backwards compatibility kinda applies (users can still specify their kernel extraConfig as a string) but it should be deprecated in favor of  sets.

###### Motivation for this change

- I want to be able to convert "module" answers into "yes" and vice-versa
- with the current kernel config system, the first defined is taken into account so
```
extraConfig = ''
OPENVSWITCH y 
OPENVSWITCH m
'';
```
will end up with `yes`. Even though this PR doesn't solve this problem, it paves the way for some kind of mkMerge mechanism.

###### Things done
-  added structuredExtraConfig and mkValuePreprocess to buildLinux args, I kept `extraConfig` as a string for backawards compatibility, structuredExtraConfig must be a flat set e.g. `{ BPF = yes; BPF_SYSCALL = y; }`
- `mkValuePreprocess` allows to override each setting, aka convert 'yes' into 'modules'  or  vice-versa

I test the changes with this overlay expression and tried compiling a few kernels (can't do all though with my poor machine).
```
  linux_test = prev.linux_4_16.override {
    ignoreConfigErrors=true;
    autoModules = false;
    kernelPreferBuiltin = true;
  };
```
Future work
[ ] Convert patches to this new format
[ ] make packages describe their kernel requirements (bcc needs BPF, openvswitch needs OPENVSWITCH etc)
For instance the openvswitch package could contain hints to the configuration:
```
 with lib.kernel;
   passthru.kernelExtraConfig = with callPackage ./lib/kernel.nix { version = kernel.version; }; {
     OPENVSWITCH  = whenAtLeast "2.0" yes;
   };
```
and have the module actually enforce that configuration:
```
    boot.kernelPatches = [ {
         name = "openvswitch";
         patch = null;
         extraConfig = lib.kernel.generateKConf pkgs.openvswitch.passthru.kernelExtraConfig;
       }
     ];
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41393
base-commit: 25ee8e0f70d510c8a828678ae6a0a9782215d0e8
