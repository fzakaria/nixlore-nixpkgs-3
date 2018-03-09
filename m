From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EBS root volume resizing doesn't work on m5.* instances
Date: Fri, 09 Mar 2018 22:51:48 +0000
Message-ID: <33417.c371968133@nixpkgs.nixlore.dev>
In-Reply-To: <33417@nixpkgs.nixlore.dev>
References: <33417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33417#issuecomment-371968133
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra a little confused at what's going on. If I look at the code that produces the message you pasted, it's definitely wrong and needs to be updated to support the NVME devices, but also isn't responsible for resizing partitions:

https://github.com/NixOS/nixpkgs/blob/eddf30cc93e1b778b6bc10d0eb1bb175385d034f/nixos/modules/virtualisation/amazon-image.nix#L94-L109

On the other hand, the partition resizing code seems fairly innocent:

https://github.com/NixOS/nixpkgs/blob/eddf30cc93e1b778b6bc10d0eb1bb175385d034f/nixos/modules/system/boot/grow-partition.nix#L31-L39

Meaning that it looks up the disk by label and resizes whatever that ends up being.

I did also spot this other place that needs updating for grub in particular, but that doesn't seem like it would prevent disk resizing:

https://github.com/NixOS/nixpkgs/blob/eddf30cc93e1b778b6bc10d0eb1bb175385d034f/nixos/modules/virtualisation/amazon-image.nix#L47
