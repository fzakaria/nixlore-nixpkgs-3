From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service does not evaluate on NixOS-18.09
Date: Wed, 19 Aug 2020 00:04:22 +0000
Message-ID: <53835.c675777530@nixpkgs.nixlore.dev>
In-Reply-To: <53835@nixpkgs.nixlore.dev>
References: <53835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53835#issuecomment-675777530
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue with both mm 9.25.0 and 9.25.3.
Worth noting: I'm using the most recent package from master together with the nixos module from 20.03. My config doesn't look too special though

```
   services.mattermost = {
     enable = true;
     siteName = "some company Mattermost";
     siteUrl = "https://mattermost.${mainDomain}";
     mutableConfig = true;
     localDatabasePassword = "...";
     listenAddress = "[::1]:8065";
   };
```
@ryantm Any thoughts?

Relevant error:
```
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:275:5:
while evaluating 'foldr' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:52:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:139:12:
while evaluating 'fold'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:55:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:59:8:
while evaluating 'showWarnings' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:302:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:136:10:
while evaluating 'foldr' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:52:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:302:33:
while evaluating 'fold'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:55:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:59:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:379:9:
while evaluating the option `warnings':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:391:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:391:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:464:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:277:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:824:51, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:16:
while evaluating 'optional' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:254:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:825:7:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:379:9:
while evaluating the option `systemd.services.mattermost.serviceConfig':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:391:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:391:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:464:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:62:
while evaluating the attribute 'condition' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:14:
while evaluating the attribute 'condition' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:14:
while evaluating the attribute 'preStart' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:379:9:
while evaluating the option `systemd.services.mattermost.preStart':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:505:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:391:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:391:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:464:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:277:44:
while evaluating 'optionalString' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:180:5, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/web-apps/mattermost.nix:179:14:
while evaluating the attribute 'text' of the derivation 'mattermost-config-raw.json' at /nix/store/rx7vzr9hxvazk43hzfdafw24rnk1dm81-nixos-20.03.2806.cb1996818ed/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'foldl' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:80:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/web-apps/mattermost.nix:11:20:
while evaluating 'foldl'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:82:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:86:8:
while evaluating 'recursiveUpdate' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:424:26, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:85:14:
while evaluating 'recursiveUpdateUntil' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:393:37, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:425:5:
while evaluating 'zipAttrsWith' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:356:21, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:403:8:
while evaluating 'zipAttrsWithNames' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:341:33, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:356:27:
while evaluating 'foldl'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:82:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:85:18:
while evaluating 'recursiveUpdate' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:424:26, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:85:14:
while evaluating 'recursiveUpdateUntil' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:393:37, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:425:5:
while evaluating 'zipAttrsWith' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:356:21, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:403:8:
while evaluating 'zipAttrsWithNames' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:341:33, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:356:27:
while evaluating 'foldl'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:82:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:85:18:
\u characters in JSON strings are currently not supported
```
