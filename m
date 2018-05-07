From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Mon, 07 May 2018 22:59:26 +0000
Message-ID: <37401.c387232232@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-387232232
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the backward compat:
````
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-jetson-18.09pre-git' at /home/tmtynkky/nixos-configs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'system.activationScripts.script' at /home/tmtynkky/nixos-configs/nixpkgs/nixos/modules/system/activation/activation-script.nix:62:9:
while evaluating 'textClosureMap' at /home/tmtynkky/nixos-configs/nixpkgs/lib/strings-with-deps.nix:70:35, called from /home/tmtynkky/nixos-configs/nixpkgs/nixos/modules/system/activation/activation-script.nix:83:18:
while evaluating 'textClosureList' at /home/tmtynkky/nixos-configs/nixpkgs/lib/strings-with-deps.nix:54:33, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/strings-with-deps.nix:71:35:
while evaluating 'f' at /home/tmtynkky/nixos-configs/nixpkgs/lib/strings-with-deps.nix:56:17, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/strings-with-deps.nix:68:9:
while evaluating 'mapAttrs' at /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:198:17, called from /home/tmtynkky/nixos-configs/nixpkgs/nixos/modules/system/activation/activation-script.nix:82:33:
while evaluating 'mapAttrs' at /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:198:17, called from /home/tmtynkky/nixos-configs/nixpkgs/nixos/modules/system/activation/activation-script.nix:81:24:
while evaluating the attribute 'mergedValue' at /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:339:5:
while evaluating anonymous function at /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:339:32, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:339:19:
while evaluating 'merge' at /home/tmtynkky/nixos-configs/nixpkgs/lib/types.nix:267:20, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:342:8:
while evaluating 'mapAttrs' at /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:198:17, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/types.nix:268:9:
while evaluating 'filterAttrs' at /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:115:23, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/types.nix:268:35:
while evaluating 'concatMap' at /home/tmtynkky/nixos-configs/nixpkgs/lib/lists.nix:104:18, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /home/tmtynkky/nixos-configs/nixpkgs/lib/types.nix:268:51, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute 'udevd' at /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /home/tmtynkky/nixos-configs/nixpkgs/lib/types.nix:268:86, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute 'optionalValue' at /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:346:5:
while evaluating 'filterOverrides' at /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:419:21, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:328:18:
while evaluating 'concatMap' at /home/tmtynkky/nixos-configs/nixpkgs/lib/lists.nix:104:18, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:425:8:
while evaluating 'concatMap' at /home/tmtynkky/nixos-configs/nixpkgs/lib/lists.nix:104:18, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating 'dischargeProperties' at /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:386:25, called from /home/tmtynkky/nixos-configs/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute 'value' at /home/tmtynkky/nixos-configs/nixpkgs/lib/types.nix:273:55:
while evaluating the attribute 'udevd' at /home/tmtynkky/nixos-configs/nixpkgs/nixos/modules/services/hardware/udev.nix:304:5:
while evaluating the attribute 'passAsFile' of the derivation 'firmware' at /home/tmtynkky/nixos-configs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'out.outPath' at /home/tmtynkky/nixos-configs/nixpkgs/lib/customisation.nix:147:13:
while evaluating the attribute 'configurePhase' of the derivation 'linux-4.16.7' at /home/tmtynkky/nixos-configs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'patches' of the derivation 'linux-config-4.16.7' at /home/tmtynkky/nixos-configs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'patches' at /home/tmtynkky/nixos-configs/nixpkgs/pkgs/os-specific/linux/kernel/manual-config.nix:97:7:
while evaluating 'optional' at /home/tmtynkky/nixos-configs/nixpkgs/lib/lists.nix:200:20, called from /home/tmtynkky/nixos-configs/nixpkgs/pkgs/os-specific/linux/kernel/manual-config.nix:97:53:
attribute 'isArm' missing, at /home/tmtynkky/nixos-configs/nixpkgs/pkgs/os-specific/linux/kernel/manual-config.nix:97:74
````

Grumble.
