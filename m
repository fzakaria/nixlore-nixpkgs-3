From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS GCE: hanging dev-mapper-foo.device for luks encrypted volumes
Date: Tue, 19 Jun 2018 09:17:14 +0000
Message-ID: <42165.c398332495@nixpkgs.nixlore.dev>
In-Reply-To: <42165@nixpkgs.nixlore.dev>
References: <42165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42165#issuecomment-398332495
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More experiments: tried the same setup with nixpkgs=channel:nixos-17.09 and it seems to work properly, so seems like a regression from 17.09/18.03 (kernel ? I might try kernel 4.9 just to confirm)
```
[root@localhost:~]# uname -a
Linux machine 4.9.25 #1-NixOS SMP Thu Apr 27 07:11:26 UTC 2017 x86_64 GNU/Linux

[root@localhost:~]# nixos-version 
17.09.3263.9e1d8b74706 (Hummingbird)

[root@localhost:~]# lsblk
NAME                                              MAJ:MIN RM  SIZE RO TYPE  MOUNTPOINT
sda                                                 8:0    0  100G  0 disk  
└─sda1                                              8:1    0 93.1G  0 part  /
sdb                                                 8:16   0  500G  0 disk  
└─n-e4f2f7331b0b11e8af4202420fd689de-machine-data 254:0    0  500G  0 crypt /data
```
