From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Fri, 18 Jun 2021 02:17:55 +0000
Message-ID: <86967.c863704455@nixpkgs.nixlore.dev>
In-Reply-To: <86967@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#issuecomment-863704455
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit which modifies `fsBefore` is giving me a build error:

```
❯ nixos-rebuild build --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /home/emmanuel/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:293:5:
while evaluating 'foldr' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:52:20, called from /home/emmanuel/projects/nixpkgs/nixos/modules/system/activation/top-level.nix:128:12:
while evaluating 'fold'' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:55:15, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:59:8:
while evaluating the attribute 'assertions' at undefined position:
while evaluating 'g' at /home/emmanuel/projects/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/modules.nix:140:72, called from /home/emmanuel/projects/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `assertions':
while evaluating the attribute 'mergedValue' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/modules.nix:537:28, called from /home/emmanuel/projects/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/home/emmanuel/projects/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix':
while evaluating 'dischargeProperties' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:609:25, called from /home/emmanuel/projects/nixpkgs/lib/modules.nix:538:137:
while evaluating the attribute 'condition' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:693:14:
while evaluating the attribute 'condition' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:693:14:
while evaluating the attribute 'enabled' at undefined position:
while evaluating 'g' at /home/emmanuel/projects/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/modules.nix:140:72, called from /home/emmanuel/projects/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `boot.zfs.enabled':
while evaluating the attribute 'mergedValue' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:551:9:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/modules.nix:547:19, called from /home/emmanuel/projects/nixpkgs/lib/modules.nix:547:14:
while evaluating the attribute 'value._type' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:648:73:
while evaluating the attribute 'value.content' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:708:14:
while evaluating the attribute 'default' at /home/emmanuel/projects/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix:113:9:
while evaluating the attribute 'boot.initrd.supportedFilesystems' at undefined position:
while evaluating 'g' at /home/emmanuel/projects/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/modules.nix:140:72, called from /home/emmanuel/projects/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `boot.initrd.supportedFilesystems':
while evaluating the attribute 'mergedValue' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/modules.nix:537:28, called from /home/emmanuel/projects/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/home/emmanuel/projects/nixpkgs/nixos/modules/system/boot/stage-1.nix':
while evaluating 'dischargeProperties' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:609:25, called from /home/emmanuel/projects/nixpkgs/lib/modules.nix:538:137:
while evaluating 'dischargeProperties' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:609:25, called from /home/emmanuel/projects/nixpkgs/lib/modules.nix:615:11:
while evaluating the attribute 'content' at /home/emmanuel/projects/nixpkgs/lib/modules.nix:693:14:
while evaluating the attribute 'system.build.fileSystems' at /home/emmanuel/projects/nixpkgs/nixos/modules/tasks/filesystems.nix:241:5:
while evaluating 'toposort' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:454:22, called from /home/emmanuel/projects/nixpkgs/nixos/modules/tasks/filesystems.nix:14:18:
while evaluating 'toposort' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:454:22, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:457:18:
while evaluating 'toposort' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:454:22, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:457:18:
while evaluating 'toposort' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:454:22, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:457:18:
while evaluating 'listDfs' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:415:35, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:456:17:
while evaluating 'dfs'' at /home/emmanuel/projects/nixpkgs/lib/lists.nix:417:27, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:430:8:
while evaluating anonymous function at /home/emmanuel/projects/nixpkgs/lib/lists.nix:420:26, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:420:15:
while evaluating 'fsBefore' at /home/emmanuel/projects/nixpkgs/nixos/lib/utils.nix:17:17, called from /home/emmanuel/projects/nixpkgs/lib/lists.nix:420:29:
while evaluating 'hasPrefix' at /home/emmanuel/projects/nixpkgs/lib/strings.nix:218:5, called from /home/emmanuel/projects/nixpkgs/nixos/lib/utils.nix:38:8:
while evaluating the attribute 'device' at /home/emmanuel/projects/nixpkgs/nixos/lib/utils.nix:30:37:
while evaluating 'normalisePath' at /home/emmanuel/projects/nixpkgs/nixos/lib/utils.nix:29:23, called from /home/emmanuel/projects/nixpkgs/nixos/lib/utils.nix:30:46:
cannot coerce null to a string, at /home/emmanuel/projects/nixpkgs/nixos/lib/utils.nix:29:30
```

I suspect the problem is that some of my mounts have a `null` device. Here's an example:

```
 fileSystems."/home" =
    { label = "NIXOS";
      fsType = "btrfs";
      options = [ "compress=zstd" "noatime" "subvol=/nixos/home" ];
    };
```

The root filesystem is mounted using a device, but the filesystem (BTRFS) has the label "NIXOS". This label is then used to mount additional subvolumes.
