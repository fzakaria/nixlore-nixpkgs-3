From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix merging options
Date: Wed, 06 Nov 2019 18:54:34 +0000
Message-ID: <72916.r312664994@nixpkgs.nixlore.dev>
In-Reply-To: <72916@nixpkgs.nixlore.dev>
References: <72916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72916#pullrequestreview-312664994
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get an `infinite recursion` after cherry-picking onto nixos-unstable:
```
error: while evaluating the attribute 'config.system.build.toplevel' at nixos/modules/system/activation/top-level.nix:274:5:
while evaluating 'foldr' at lib/lists.nix:52:20, called from nixos/modules/system/activation/top-level.nix:138:12:
while evaluating 'fold'' at lib/lists.nix:55:15, called from lib/lists.nix:59:8:
while evaluating the attribute 'assertions' at undefined position:
while evaluating anonymous function at lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at lib/modules.nix:336:9:
while evaluating the option `assertions':
while evaluating the attribute 'isDefined' at lib/modules.nix:373:5:
while evaluating the attribute 'values' at lib/modules.nix:362:9:
while evaluating the attribute 'values' at lib/modules.nix:456:7:
while evaluating anonymous function at lib/modules.nix:348:28, called from lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at lib/modules.nix:415:25, called from lib/modules.nix:349:62:
while evaluating the attribute 'condition' at lib/modules.nix:500:14:
while evaluating the attribute 'condition' at lib/modules.nix:500:14:
while evaluating the attribute 'enable' at undefined position:
while evaluating anonymous function at lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at lib/modules.nix:336:9:
while evaluating the option `networking.wireless.enable':
while evaluating the attribute 'isDefined' at lib/modules.nix:373:5:
while evaluating the attribute 'values' at lib/modules.nix:362:9:
while evaluating the attribute 'values' at lib/modules.nix:456:7:
while evaluating anonymous function at lib/modules.nix:348:28, called from lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at lib/modules.nix:415:25, called from lib/modules.nix:349:62:
while evaluating 'dischargeProperties' at lib/modules.nix:415:25, called from lib/modules.nix:421:11:
while evaluating the attribute 'condition' at lib/modules.nix:500:14:
while evaluating the attribute 'condition' at lib/modules.nix:500:14:
while evaluating the attribute 'condition' at lib/modules.nix:500:14:
while evaluating the attribute 'networking.wireless.enable' at undefined position:
while evaluating anonymous function at lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at lib/modules.nix:336:9:
infinite recursion encountered, at lib/modules.nix:336:9
```
