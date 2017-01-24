From: "dmmarkov" <dmmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheWrapper broken
Date: Tue, 24 Jan 2017 06:39:04 +0000
Message-ID: <21984.c274722420@nixpkgs.nixlore.dev>
In-Reply-To: <21984@nixpkgs.nixlore.dev>
References: <21984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21984#issuecomment-274722420
X-GitHub-Login: dmmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > attribute ‘config’ at /home/testagent/project1/nixpkgs/pkgs/stdenv/custom/default.nix:11:5 already defined at /home/testagent/project1/nixpkgs/pkgs/stdenv/custom/default.nix:9:12

> That's odd, can you show me your pkgs/stdenv/custom/default.nix ?

Yes, you are rigth. I make mistake. I reset any local changes and update again from nixpkgs-unstable.
Trace of errors for workaround

```
trace: Enabling CCACHE
error: while evaluating the attribute ‘pkgs’ at /home/testagent/project1/nixpkgs/nixos/lib/eval-config.nix:61:32:
while evaluating the attribute ‘_module.args’ at /home/testagent/project1/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/lib/modules.nix:75:45, called from /home/testagent/project1/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/testagent/project1/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `_module.args':
while evaluating the attribute ‘mergedValue’ at /home/testagent/project1/nixpkgs/lib/modules.nix:327:5:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/lib/modules.nix:327:32, called from /home/testagent/project1/nixpkgs/lib/modules.nix:327:19:
while evaluating ‘merge’ at /home/testagent/project1/nixpkgs/lib/types.nix:201:20, called from /home/testagent/project1/nixpkgs/lib/modules.nix:330:8:
while evaluating ‘mapAttrs’ at /home/testagent/project1/nixpkgs/lib/attrsets.nix:198:17, called from /home/testagent/project1/nixpkgs/lib/types.nix:202:9:
while evaluating ‘filterAttrs’ at /home/testagent/project1/nixpkgs/lib/attrsets.nix:115:23, called from /home/testagent/project1/nixpkgs/lib/types.nix:202:35:
while evaluating ‘concatMap’ at /home/testagent/project1/nixpkgs/lib/lists.nix:79:18, called from /home/testagent/project1/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/lib/types.nix:202:51, called from /home/testagent/project1/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘pkgs’ at /home/testagent/project1/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/lib/types.nix:202:86, called from /home/testagent/project1/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /home/testagent/project1/nixpkgs/lib/modules.nix:334:5:
while evaluating ‘filterOverrides’ at /home/testagent/project1/nixpkgs/lib/modules.nix:407:21, called from /home/testagent/project1/nixpkgs/lib/modules.nix:316:18:
while evaluating ‘concatMap’ at /home/testagent/project1/nixpkgs/lib/lists.nix:79:18, called from /home/testagent/project1/nixpkgs/lib/modules.nix:413:8:
while evaluating ‘concatMap’ at /home/testagent/project1/nixpkgs/lib/lists.nix:79:18, called from /home/testagent/project1/nixpkgs/lib/modules.nix:311:17:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/lib/modules.nix:311:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /home/testagent/project1/nixpkgs/lib/modules.nix:374:25, called from /home/testagent/project1/nixpkgs/lib/modules.nix:312:62:
while evaluating the attribute ‘value’ at /home/testagent/project1/nixpkgs/lib/types.nix:207:55:
while evaluating the attribute ‘pkgs’ at /home/testagent/project1/nixpkgs/nixos/modules/misc/nixpkgs.nix:102:5:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/pkgs/top-level/impure.nix:4:1, called from /home/testagent/project1/nixpkgs/nixos/modules/misc/nixpkgs.nix:102:25:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/pkgs/top-level/default.nix:20:1, called from /home/testagent/project1/nixpkgs/pkgs/top-level/impure.nix:43:1:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/pkgs/stdenv/booter.nix:42:1, called from /home/testagent/project1/nixpkgs/pkgs/top-level/default.nix:89:10:
while evaluating ‘fold’ at /home/testagent/project1/nixpkgs/lib/lists.nix:29:19, called from /home/testagent/project1/nixpkgs/pkgs/stdenv/booter.nix:68:4:
while evaluating ‘fold'’ at /home/testagent/project1/nixpkgs/lib/lists.nix:32:15, called from /home/testagent/project1/nixpkgs/lib/lists.nix:36:8:
while evaluating ‘folder’ at /home/testagent/project1/nixpkgs/pkgs/stdenv/booter.nix:58:22, called from /home/testagent/project1/nixpkgs/lib/lists.nix:35:14:
while evaluating ‘allPackages’ at /home/testagent/project1/nixpkgs/pkgs/top-level/default.nix:79:17, called from /home/testagent/project1/nixpkgs/pkgs/stdenv/booter.nix:66:5:
while evaluating anonymous function at /home/testagent/project1/nixpkgs/pkgs/top-level/stage.nix:12:1, called from /home/testagent/project1/nixpkgs/pkgs/top-level/default.nix:79:26:
while evaluating ‘fix’ at /home/testagent/project1/nixpkgs/lib/trivial.nix:29:9, called from /home/testagent/project1/nixpkgs/pkgs/top-level/stage.nix:96:3:
while evaluating ‘extends’ at /home/testagent/project1/nixpkgs/lib/trivial.nix:54:24, called from /home/testagent/project1/nixpkgs/lib/trivial.nix:29:20:
while evaluating ‘extends’ at /home/testagent/project1/nixpkgs/lib/trivial.nix:54:24, called from /home/testagent/project1/nixpkgs/lib/trivial.nix:54:42:
while evaluating ‘stdenvOverrides’ at /home/testagent/project1/nixpkgs/pkgs/top-level/stage.nix:69:27, called from /home/testagent/project1/nixpkgs/lib/trivial.nix:54:67:
while evaluating the attribute ‘stdenv.overrides’ at /home/testagent/project1/nixpkgs/pkgs/top-level/stage.nix:53:5:
while evaluating the attribute ‘stdenv’ at /home/testagent/project1/nixpkgs/pkgs/stdenv/custom/default.nix:49:5:
while evaluating ‘replaceStdenv’ at /home/testagent/project1/ecobuild/override.nix:7:21, called from /home/testagent/project1/nixpkgs/pkgs/stdenv/custom/default.nix:49:14:
while evaluating ‘override’ at /home/testagent/project1/nixpkgs/lib/customisation.nix:60:20, called from /home/testagent/project1/ecobuild/override.nix:7:31:
while evaluating ‘makeOverridable’ at /home/testagent/project1/nixpkgs/lib/customisation.nix:54:24, called from /home/testagent/project1/nixpkgs/lib/customisation.nix:60:29:
anonymous function at /home/testagent/project1/nixpkgs/pkgs/stdenv/generic/default.nix:3:1 called with unexpected argument ‘ccacheWrapper’, at /home/testagent/project1/nixpkgs/lib/customisation.nix:56:12
```
