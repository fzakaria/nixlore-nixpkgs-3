From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/root is not created under some circumstances and prevents profile switching
Date: Mon, 18 Jun 2018 10:25:51 +0000
Message-ID: <32406.c398010467@nixpkgs.nixlore.dev>
In-Reply-To: <32406@nixpkgs.nixlore.dev>
References: <32406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32406#issuecomment-398010467
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My problem was probably unrelated. It appears `blkid` misdetected some zfs signatures on the device:
```
[root@lucifer:~]# blkid -p -i /dev/sda2 
blkid: /dev/sda2: ambivalent result (probably more filesystems on the device, use wipefs(8) to see more details)
```
I got rid of them by running
```
wipefs --backup -f --all -t zfs_member /dev/sda2
```
