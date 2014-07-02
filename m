From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: '$out/lib/udev/vdev_id -d sdc': No such file or directory
Date: Wed, 02 Jul 2014 13:51:20 +0000
Message-ID: <3161.c47778067@nixpkgs.nixlore.dev>
In-Reply-To: <3161@nixpkgs.nixlore.dev>
References: <3161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3161#issuecomment-47778067
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1126 I have been trying to maintain it, yes.

That error should be harmless. What the vdev_id script does is that it tries to create aliases for your hard disks that give you indications of their physical location on your system. It's mostly useful for when you have many hard disks on a system and you want to make sure that e.g. when a disk fails, you are replacing the correct one.

However, this is not supported in NixOS yet. Nevertheless, this error should be fixed. The command is failing because its path is incorrect - the "$out" substring is meaningless in that context -- it's a remnant of the Nix expression.

Nevertheless, even if we fix this error, this doesn't mean this feature will be supported immediately - a config file with the device locations needs to exist in /etc, and we don't have a NixOS option to configure that yet...
