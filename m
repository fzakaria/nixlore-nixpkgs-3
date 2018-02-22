From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `disabledModules = [ "services/mail/rspamd.nix" ]` evaluation error
Date: Thu, 22 Feb 2018 21:07:08 +0000
Message-ID: <35286.c367822267@nixpkgs.nixlore.dev>
In-Reply-To: <35286@nixpkgs.nixlore.dev>
References: <35286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35286#issuecomment-367822267
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I can confirm disabling both do work, thanks!

That said, I still don't understand how the final error message error is output (so I'll leave this open for now, maybe?). The result of `nixos-rebuild build --show-trace |& sed 's_/nix/var/nix/profiles/per-user/root/channels/_<nixpkgs>/_g'` on my machine is:
```
building Nix...
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at <nixpkgs>/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:252:5:
while evaluating ‘foldr’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:34:20, called from <nixpkgs>/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:132:12:
while evaluating ‘fold'’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:37:15, called from <nixpkgs>/nixos/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘showWarnings’ at <nixpkgs>/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:98:18, called from <nixpkgs>/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:105:16:
while evaluating ‘foldr’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:34:20, called from <nixpkgs>/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:98:23:
while evaluating ‘fold'’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:37:15, called from <nixpkgs>/nixos/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute ‘warnings’ at <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:75:45, called from <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:344:5:
while evaluating ‘filterOverrides’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:419:21, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:328:18:
while evaluating ‘concatMap’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:102:18, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:425:8:
while evaluating ‘concatMap’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:102:18, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating ‘dischargeProperties’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:386:25, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute ‘value’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:216:48:
while evaluating the attribute ‘config.warnings’ at <nixpkgs>/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:710:5:
while evaluating ‘mapAttrsToList’ at <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:223:23, called from <nixpkgs>/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:710:29:
while evaluating the attribute ‘services’ at <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:75:45, called from <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `systemd.services':
while evaluating the attribute ‘isDefined’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:344:5:
while evaluating ‘filterOverrides’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:419:21, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:328:18:
while evaluating ‘concatMap’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:102:18, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:425:8:
while evaluating ‘concatMap’ at <nixpkgs>/nixos/nixpkgs/lib/lists.nix:102:18, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating ‘dischargeProperties’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:386:25, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute ‘condition’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:467:14:
while evaluating the attribute ‘condition’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:467:14:
while evaluating the attribute ‘condition’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:467:14:
while evaluating the attribute ‘enable’ at <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:75:45, called from <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `services.rmilter.enable':
while evaluating the attribute ‘isDefined’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:344:5:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:333:19, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:333:14:
while evaluating the attribute ‘value._type’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:424:73:
while evaluating the attribute ‘value.content’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:482:14:
while evaluating the attribute ‘default’ at <nixpkgs>/nixos/nixpkgs/nixos/modules/services/mail/rmilter.nix:55:9:
while evaluating the attribute ‘rspamd.enable’ at <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:75:45, called from <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `services.rmilter.rspamd.enable':
while evaluating the attribute ‘isDefined’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:344:5:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:333:19, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:333:14:
while evaluating the attribute ‘value._type’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:424:73:
while evaluating the attribute ‘value.content’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:482:14:
while evaluating the attribute ‘default’ at <nixpkgs>/nixos/nixpkgs/nixos/modules/services/mail/rmilter.nix:130:11:
while evaluating the attribute ‘services.rspamd’ at <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:75:45, called from <nixpkgs>/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating ‘yieldConfig’ at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:74:29, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:77:16:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:80:24, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:80:11:
while evaluating anonymous function at <nixpkgs>/nixos/nixpkgs/lib/modules.nix:81:26, called from <nixpkgs>/nixos/nixpkgs/lib/modules.nix:81:13:
The option `services.rspamd.workers' defined in `<nixpkgs>/nixos/nixpkgs/nixos/modules/services/mail/rspamd.nix' does not exist.
```
So I can't find the same error message as you. Maybe you are using a version of nix other than 1.11.16, thanks to which the “option definition location” logic changes? I'm trying to understand whether this error message is more likely an issue in my nix version or in my disabledModules version, as you appear to have the correct error message.

Anyway, you're right in that I could have found the solution for my original problem with --show-trace, as rmilter does appear in it despite the last error message, sorry for not having thought of investigating it further!
