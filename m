From: "damianbaar" <damianbaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading EC2 from 18.09 to 19.03 fails
Date: Tue, 30 Jul 2019 10:53:33 +0000
Message-ID: <62824.c516369379@nixpkgs.nixlore.dev>
In-Reply-To: <62824@nixpkgs.nixlore.dev>
References: <62824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62824#issuecomment-516369379
X-GitHub-Login: damianbaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-image.nix#L54) is the problem. I've solved it by adding `boot.loader.grub.device = lib.mkForce "/dev/nvme0n1";`
