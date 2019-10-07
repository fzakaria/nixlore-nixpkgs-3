From: "zfnmxt" <zfnmxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Best way to install old versions of GHC?
Date: Mon, 07 Oct 2019 14:36:14 +0000
Message-ID: <70633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70633
X-GitHub-Login: zfnmxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I need to install GHC 8.0.2. I found this [NUR repo](https://github.com/mpickering/old-ghc-nix) that contains all GHC versions. (I was alternatively told to pin an old version of nixpkgs and get it from there--is there a good reason to chose option one over the other?) 

I've tried to make an overlay that adds `ghc802` to the `haskell.compiler` set like so:

```nix
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
    overlays = [
      (self: super: {
        haskell.compiler = super.haskell.compiler // { ghc802 = self.nur.repos.mpickering.ghc.ghc802; } ;
        nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
          inherit pkgs;
        };
      })
    ];
  };
```

Unfortunately, `nixos-rebuild switch --show-trace` then yields this error:

```txt
[~]$ sudo nixos-rebuild switch  --show-trace                                                                        
[sudo] password for zfnmxt: 
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /home/zfnmxt/repos/nixpkgs/nixos/modules/system/activation/top-level.nix:274:5:
while evaluating 'foldr' at /home/zfnmxt/repos/nixpkgs/lib/lists.nix:52:20, called from /home/zfnmxt/repos/nixpkgs/nixos/modules/system/activation/top-level.nix:138:12:
while evaluating 'fold'' at /home/zfnmxt/repos/nixpkgs/lib/lists.nix:55:15, called from /home/zfnmxt/repos/nixpkgs/lib/lists.nix:59:8:
while evaluating 'showWarnings' at /home/zfnmxt/repos/nixpkgs/lib/trivial.nix:265:28, called from /home/zfnmxt/repos/nixpkgs/nixos/modules/system/activation/top-level.nix:135:10:
while evaluating 'foldr' at /home/zfnmxt/repos/nixpkgs/lib/lists.nix:52:20, called from /home/zfnmxt/repos/nixpkgs/lib/trivial.nix:265:33:
while evaluating 'fold'' at /home/zfnmxt/repos/nixpkgs/lib/lists.nix:55:15, called from /home/zfnmxt/repos/nixpkgs/lib/lists.nix:59:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:336:9:
while evaluating the option `warnings':
while evaluating the attribute 'isDefined' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:373:5:
while evaluating the attribute 'values' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:456:7:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:348:28, called from /home/zfnmxt/repos/nixpkgs/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:415:25, called from /home/zfnmxt/repos/nixpkgs/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:234:44:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/nixos/modules/system/boot/systemd.nix:775:51, called from /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:234:16:
while evaluating 'optional' at /home/zfnmxt/repos/nixpkgs/lib/lists.nix:254:20, called from /home/zfnmxt/repos/nixpkgs/nixos/modules/system/boot/systemd.nix:776:7:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:336:9:
while evaluating the option `systemd.services.tlp.serviceConfig':
while evaluating the attribute 'mergedValue' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:368:5:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:368:32, called from /home/zfnmxt/repos/nixpkgs/lib/modules.nix:368:19:
while evaluating 'merge' at /home/zfnmxt/repos/nixpkgs/lib/types.nix:283:20, called from /home/zfnmxt/repos/nixpkgs/lib/modules.nix:371:8:
while evaluating 'filterAttrs' at /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:124:23, called from /home/zfnmxt/repos/nixpkgs/lib/types.nix:284:35:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:125:29, called from /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:125:18:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/types.nix:284:51, called from /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:125:62:
while evaluating the attribute 'ExecStart' at /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:344:7:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/types.nix:284:86, called from /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:344:15:
while evaluating the attribute 'optionalValue' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:375:5:
while evaluating the attribute 'values' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:456:7:
while evaluating anonymous function at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:348:28, called from /home/zfnmxt/repos/nixpkgs/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /home/zfnmxt/repos/nixpkgs/lib/modules.nix:415:25, called from /home/zfnmxt/repos/nixpkgs/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /home/zfnmxt/repos/nixpkgs/lib/types.nix:288:60:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'tlp-1.2.2' at /home/zfnmxt/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating 'getOutput' at /home/zfnmxt/repos/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
attribute 'lib' missing, at /home/zfnmxt/repos/nixpkgs/pkgs/top-level/all-packages.nix:10079:16
```
where `/home/zfnmxt/repos/nixpkgs/pkgs/top-level/all-packages.nix:10079`:

```nix
  shellcheck = haskell.lib.justStaticExecutables haskellPackages.ShellCheck;
```

It seems like somehow I've overwritten the `haskell` attribute set or something. What am I doing wrong? Is there a better way?

Thanks a lot!

## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```txt
[~]$ nix run nixpkgs.nix-info -c nix-info -m                                                   
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.76, NixOS, 20.03.git.441638e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(zfnmxt): `""`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96, nixos-hardware"`
 - nixpkgs: `/home/zfnmxt/repos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70633
