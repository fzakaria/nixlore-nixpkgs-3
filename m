From: "ORESoftware" <ORESoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Fri, 14 Jun 2019 04:52:55 +0000
Message-ID: <22211.c501966901@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-501966901
X-GitHub-Login: ORESoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what `df` says on an EC2 instance:

```
[root@ip-172-xx-xx-139:~]# df -H
Filesystem                Size  Used Avail Use% Mounted on
devtmpfs                  1.7G     0  1.7G   0% /dev
tmpfs                      17G     0   17G   0% /dev/shm
tmpfs                     8.3G  4.4M  8.3G   1% /run
tmpfs                      17G  369k   17G   1% /run/wrappers
/dev/disk/by-label/nixos  3.2G  3.1G     0 100% /
tmpfs                      17G     0   17G   0% /sys/fs/cgroup
tmpfs                     3.3G     0  3.3G   0% /run/user/0
```

does anyone know how to resize it so I can use more than just 3.2 GB?
