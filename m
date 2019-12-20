From: "iterprise" <iterprise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: fails to start VMs, "Kernel driver not accessible"
Date: Fri, 20 Dec 2019 18:06:09 +0000
Message-ID: <75808.c568023141@nixpkgs.nixlore.dev>
In-Reply-To: <75808@nixpkgs.nixlore.dev>
References: <75808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75808#issuecomment-568023141
X-GitHub-Login: iterprise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. If i run Vbox not on root user I got "Kernel driver not accessible"

I don't have virtualbox in my user environment but i still have got this problem. 
type VirtualBox
VirtualBox /run/current-system/sw/bin/VirtualBox

groups 
users wheel networkmanager libvirtd vboxusers kvm

id
uid=1000(user) gid=100(users) группы=100(users),1(wheel),57(networkmanager),67(libvirtd),72(vboxusers),302(kvm)

ls -l /dev/vbox*
crw-rw---- 1 root vboxusers 10, 58 дек 20 19:59 /dev/vboxdrv
crw-rw-rw- 1 root root      10, 57 дек 20 19:59 /dev/vboxdrvu
crw-rw---- 1 root vboxusers 10, 56 дек 20 19:59 /dev/vboxnetctl

/dev/vboxusb:
итого 0
drwxr-x--- 2 root vboxusers 100 дек 20 19:59 002
drwxr-x--- 2 root vboxusers  60 дек 20 19:59 003
