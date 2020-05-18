From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Mon, 18 May 2020 10:30:21 +0000
Message-ID: <86061.c630094405@nixpkgs.nixlore.dev>
In-Reply-To: <86061@nixpkgs.nixlore.dev>
References: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061#issuecomment-630094405
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it could have been because of your mkForce. The zram module only adds a service to set up a zram device and adds the device to swapDevices here: https://github.com/NixOS/nixpkgs/blob/62e866e4fd6e414c469f365e1c9b3fb0c80b8e8d/nixos/modules/config/zram.nix#L178

So I don't think it's a bug, but a configuration error?
