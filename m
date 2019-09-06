From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: enable copyKernels by default
Date: Fri, 06 Sep 2019 06:42:46 +0000
Message-ID: <68187.c528732343@nixpkgs.nixlore.dev>
In-Reply-To: <68187@nixpkgs.nixlore.dev>
References: <68187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68187#issuecomment-528732343
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually that option is auto-detected just fine. 

I am using ZFS with the following layout:
```
nvme0n1                                                                 259:0    0   477G  0 disk  
├─nvme0n1p1                                                             259:1    0   780M  0 part  /boot/EFI
├─nvme0n1p2                                                             259:2    0   1.1G  0 part  
│ └─boot                                                                254:0    0   1.1G  0 crypt /boot
├─nvme0n1p3                                                             259:3    0  15.3G  0 part  
│ └─dev-disk-…                                                          254:2    0  15.3G  0 crypt [SWAP]
└─nvme0n1p4                                                             259:4    0 459.8G  0 part  
  └─root                                                                254:1    0 459.8G  0 crypt 
```

Both /boot and the zfs pool have their own luks container. /boot/EFI is really just the EFI binaries. I have copies of the kernels in /boot/kernels without having to set the option.
