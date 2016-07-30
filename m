From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy service requires configuration option, prints confusing error message when not present
Date: Sat, 30 Jul 2016 16:42:17 +0000
Message-ID: <17381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17381
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sorry if I'm missing something obvious, thanks in advance for the help!

I got the titular error message after configuring Mopidy as follows:

``` nix
  services.mopidy.enable = true;
```

Here's the trace:

```
(init)code/bayesian-methods-for-hackers > sudo nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:246:5:
while evaluating ‘fold’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:29:19, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:127:12:
while evaluating ‘fold'’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:32:15, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:36:8:
while evaluating ‘showWarnings’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:93:18, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:100:16:
while evaluating ‘fold’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:29:19, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:93:23:
while evaluating ‘fold'’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:32:15, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:36:8:
while evaluating the attribute ‘warnings’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:199:48:
while evaluating the attribute ‘config.warnings’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:630:5:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:224:10, called from undefined position:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:630:51, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:224:16:
while evaluating ‘optional’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:175:20, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:631:7:
while evaluating the attribute ‘serviceConfig.Type’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `systemd.services.mopidy.serviceConfig':
while evaluating the attribute ‘mergedValue’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:314:5:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:314:32, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘merge’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/types.nix:140:20, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:317:8:
while evaluating ‘mapAttrs’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:198:17, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/types.nix:141:9:
while evaluating ‘filterAttrs’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:115:23, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/types.nix:141:35:
while evaluating ‘concatMap’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/types.nix:141:51, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘ExecStart’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:329:7:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/types.nix:141:86, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:329:15:
while evaluating the attribute ‘optionalValue’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:321:5:
while evaluating ‘filterOverrides’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/types.nix:146:55:
while evaluating the attribute ‘ExecStart’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/nixos/modules/services/audio/mopidy.nix:80:9:
while evaluating the attribute ‘text’ of the derivation ‘mopidy.conf’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘configuration’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/j9j7zrrj13gh8cz7wdj39c92j295jl9i-nixos-16.09pre85931.125ffff/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `services.mopidy.configuration':
The option `services.mopidy.configuration' is used but not defined
```
### Steps to reproduce
1. Put the above stanza in your configuration.nix
2. `nixos-rebuild switch`
## Technical details
- System: 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: same as nixos version

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17381
