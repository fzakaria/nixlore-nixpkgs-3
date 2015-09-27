From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Sun, 27 Sep 2015 11:46:05 +0000
Message-ID: <7771.c143544978@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-143544978
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So well, this is strange:

I have `services.taskserver.enable = true;` in my `configuration.nix` but I cannot `nixos-rebuild build -I $NIXPKGS_CLONE`, it gives me (with `--show-trace`):

```
building Nix...
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-lucy-16.03.git.be77030’ at /home/m/archive/development/contrib/nixpkgs/nixos/modules/system/activation/top-level.nix:102:7:
while evaluating the attribute ‘sources’ of the derivation ‘etc’ at /home/m/archive/development/contrib/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /home/m/archive/development/contrib/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute ‘source’ at /home/m/archive/development/contrib/nixpkgs/lib/attrsets.nix:154:44:
while evaluating anonymous function at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:74:45, called from /home/m/archive/development/contrib/nixpkgs/lib/attrsets.nix:154:52:
while evaluating the attribute ‘value’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `environment.etc.crontab.source':
while evaluating the attribute ‘mergedValue’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:314:5:
while evaluating anonymous function at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:314:32, called from /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘check’ at /home/m/archive/development/contrib/nixpkgs/lib/types.nix:106:15, called from /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:315:10:
while evaluating the attribute ‘allFiles’ of the derivation ‘crontabs’ at /home/m/archive/development/contrib/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘text’ of the derivation ‘system-crontab’ at /home/m/archive/development/contrib/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘pkgs’ of the derivation ‘system-path’ at /home/m/archive/development/contrib/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘environment.systemPackages’ at /home/m/archive/development/contrib/nixpkgs/lib/attrsets.nix:154:44:
while evaluating anonymous function at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:74:45, called from /home/m/archive/development/contrib/nixpkgs/lib/attrsets.nix:154:52:
while evaluating the attribute ‘value’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `environment.systemPackages':
while evaluating the attribute ‘isDefined’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:391:21, called from /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /home/m/archive/development/contrib/nixpkgs/lib/lists.nix:62:18, called from /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /home/m/archive/development/contrib/nixpkgs/lib/lists.nix:62:18, called from /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:361:25, called from /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /home/m/archive/development/contrib/nixpkgs/lib/modules.nix:199:48:
while evaluating the attribute ‘config.systemPackages’ at /home/m/config/nixos/lucy.nix:74:3:
while evaluating anonymous function at /nix/store/p0vssf88ya6knw7bz03ijd1bivrz5vbi-nixos/pkgs/networkingPackages.nix:10:1, called from /home/m/config/nixos/lucy.nix:81:19:
while evaluating ‘wlanPkgs’ at /nix/store/p0vssf88ya6knw7bz03ijd1bivrz5vbi-nixos/pkgs/networkingPackages.nix:3:14, called from /nix/store/p0vssf88ya6knw7bz03ijd1bivrz5vbi-nixos/pkgs/networkingPackages.nix:24:7:
while evaluating the attribute ‘config.networking.wireless.enable’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/attrsets.nix:154:44:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:74:45, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/attrsets.nix:154:52:
while evaluating the attribute ‘value’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:287:9:
while evaluating the option `networking.wireless.enable':
while evaluating the attribute ‘isDefined’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:391:21, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/lists.nix:62:18, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/lists.nix:62:18, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:361:25, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:299:62:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘enable’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/attrsets.nix:154:44:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:74:45, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/attrsets.nix:154:52:
while evaluating the attribute ‘value’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:287:9:
while evaluating the option `networking.networkmanager.enable':
while evaluating the attribute ‘isDefined’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:391:21, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/lists.nix:62:18, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/lists.nix:62:18, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:361:25, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:299:62:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:437:14:
while evaluating the attribute ‘services.xserver.desktopManager.gnome3’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/attrsets.nix:154:44:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:74:45, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/attrsets.nix:154:52:
while evaluating ‘yieldConfig’ at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:73:29, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:76:16:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:79:24, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:79:11:
while evaluating anonymous function at /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:80:26, called from /nix/store/5jkqr0fg43yim48n05bs09nrrmrvigsq-nixos-16.03pre69426.2a574cb/nixos/lib/modules.nix:80:13:
The option `services.taskserver' defined in `/nix/store/p0vssf88ya6knw7bz03ijd1bivrz5vbi-nixos/services/taskwarrior.nix' does not exist.
```

And I don't know how to debug my `configuration.nix` with `nix-repl` - can someone help me?
