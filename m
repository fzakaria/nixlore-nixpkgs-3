From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Wed, 09 Feb 2022 18:58:17 +0000
Message-ID: <86061.c1034092231@nixpkgs.nixlore.dev>
In-Reply-To: <86061@nixpkgs.nixlore.dev>
References: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061#issuecomment-1034092231
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the build-vm code overrides `swapDevices` completely, just like it does filesystems, since the VM obviously won't have the same hard disks attached as the real system does. In this specific case it would have been fine to leave it be, but the build-vm code doesn't know that, and it would be rather difficult to make it do so. Probably fine to leave this as is.
