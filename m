From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg down
Date: Wed, 01 Apr 2020 07:01:40 +0000
Message-ID: <83929.c607072261@nixpkgs.nixlore.dev>
In-Reply-To: <83929@nixpkgs.nixlore.dev>
References: <83929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83929#issuecomment-607072261
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to concur with the `--show-trace`
```
while evaluating definitions from `/home/jon/projects/nixpkgs/nixos/modules/security/systemd-confinement.nix':
while evaluating 'dischargeProperties' at /home/jon/projects/nixpkgs/lib/modules.nix:467:25, called from /home/jon/projects/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'value' at /home/jon/projects/nixpkgs/lib/modules.nix:281:44:
while evaluating 'mapAttrsToList' at /home/jon/projects/nixpkgs/lib/attrsets.nix:233:23, called from /home/jon/projects/nixpkgs/nixos/modules/security/systemd-confinement.nix:147:40:
while evaluating the attribute 'systemd.services' at undefined position:
while evaluating anonymous function at /home/jon/projects/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/jon/projects/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `systemd.services':
while evaluating the attribute 'mergedValue' at /home/jon/projects/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /home/jon/projects/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /home/jon/projects/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /home/jon/projects/nixpkgs/lib/modules.nix:395:28, called from /home/jon/projects/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/home/jon/projects/nixpkgs/nixos/modules/services/desktops/geoclue2.nix':
while evaluating 'dischargeProperties' at /home/jon/projects/nixpkgs/lib/modules.nix:467:25, called from /home/jon/projects/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'enable' at undefined position:
while evaluating anonymous function at /home/jon/projects/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/jon/projects/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `services.geoclue2.enable':
while evaluating the attribute 'mergedValue' at /home/jon/projects/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /home/jon/projects/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /home/jon/projects/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /home/jon/projects/nixpkgs/lib/modules.nix:395:28, called from /home/jon/projects/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/home/jon/projects/nixpkgs/nixos/modules/config/locale.nix':
while evaluating 'dischargeProperties' at /home/jon/projects/nixpkgs/lib/modules.nix:467:25, called from /home/jon/projects/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'provider' at undefined position:
while evaluating anonymous function at /home/jon/projects/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/jon/projects/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `location.provider':
while evaluating the attribute 'mergedValue' at /home/jon/projects/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /home/jon/projects/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /home/jon/projects/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /home/jon/projects/nixpkgs/lib/modules.nix:395:28, called from /home/jon/projects/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/home/jon/projects/nixpkgs/nixos/modules/services/desktops/geoclue2.nix':
while evaluating 'dischargeProperties' at /home/jon/projects/nixpkgs/lib/modules.nix:467:25, called from /home/jon/projects/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'condition' at /home/jon/projects/nixpkgs/lib/modules.nix:552:14:
infinite recursion encountered, at /home/jon/projects/nixpkgs/lib/modules.nix:552:14
```
