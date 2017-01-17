From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 21:50:09 +0000
Message-ID: <21943.c273311137@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273311137
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Amazon support UEFI? With it it might be simple enough to just manually do the bootloader installation, which AFAICT is the only thing the VM is used for.

@dezgeg you mean using systemd-boot? I don't think EC2 supports UEFI yet, unfortunately, but we probably also don't need a full grub (since a boot menu is useless on EC2). Perhaps something like `extlinux` could be plugged in easily, but that seems like a bigger change.
