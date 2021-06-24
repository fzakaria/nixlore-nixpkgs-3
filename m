From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Thu, 24 Jun 2021 02:00:58 +0000
Message-ID: <6603.c867274040@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-867274040
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nixos 21.05 and want to add the "nofail" option for swap devices that are in raid1.

Options:

1. I can send a PR for a `swapDevices.*.options` option that gets passed to `fstab`. I have this and can put it up quickly. This mirrors `fileSystems.<name>.options`.
2. I can send a PR for a specific `swapDevices.*.nofail` option.
3. I can use `fileSystems."swapN"`, which can support arbitrary options. But then `hardware-configuration.nix` won't be reproduced correctly.

Any opinions?
