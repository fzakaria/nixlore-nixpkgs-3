From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] platformio: add git, cleanup derivation
Date: Fri, 12 Jan 2018 01:48:44 +0000
Message-ID: <33677.c357119412@nixpkgs.nixlore.dev>
In-Reply-To: <33677@nixpkgs.nixlore.dev>
References: <33677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33677#issuecomment-357119412
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use with code on a Parallels shared folder: manual remount is required.
1. Stop `prlfsmountd.service` (`systemctl stop prlfsmountd.service`)
2. `mount -t prl_fs ${share_name} ${desired/mnt/path}`
apparently prlfsmountd monitors fs mounts and remounts all shares if the mount options are modified
Optionally run `nixos-generate-config` to add fs mount to `/etc/nixos/hardware-config.nix`, and maybe disable prlfsmountd entirely.

For the above I'll look into adding a NixOS parallels tools config flag for disabling the service, with a disclaimer.
