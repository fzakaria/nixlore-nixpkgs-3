From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/vagrant-virtualbox-image: init
Date: Sun, 18 Oct 2020 20:47:55 +0000
Message-ID: <76071.c711420610@nixpkgs.nixlore.dev>
In-Reply-To: <76071@nixpkgs.nixlore.dev>
References: <76071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76071#issuecomment-711420610
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starts after `VBoxManage modifyvm c9a1e597-123b-4fdc-998a-a6f4cca03c29 --usb off`, but missing passwordless sudo.

Rebuilt with a config including `security.sudo.wheelNeedsPassword = false;`, applied the same `modifyvm` command, and successfully booted!

It's not clear to me how to modify https://github.com/NixOS/nixpkgs/blob/d6daf4509202fcfec5fdc0d0d19c1a3fccfdcd32/nixos/modules/virtualisation/virtualbox-image.nix#L77 to share code with this target without adding (imo) unnecessary USB and audio support
