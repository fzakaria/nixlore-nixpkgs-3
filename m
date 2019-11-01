From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ec2-utils: init at 0.5.1, include in amazon-image profile
Date: Fri, 01 Nov 2019 20:55:00 +0000
Message-ID: <67347.c548947405@nixpkgs.nixlore.dev>
In-Reply-To: <67347@nixpkgs.nixlore.dev>
References: <67347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67347#issuecomment-548947405
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a minimal test of booting a `t3a.nano` AMI on this branch, with the change to register the root device as `xvda`, and verified the the symlink exists:

```
[root@ip-172-31-18-196:~]# ls -lh /dev/nvme0* /dev/xvda*
crw------- 1 root root 249, 0 Nov  1 20:47 /dev/nvme0
brw-rw---- 1 root disk 259, 0 Nov  1 20:47 /dev/nvme0n1
brw-rw---- 1 root disk 259, 2 Nov  1 20:47 /dev/nvme0n1p1
lrwxrwxrwx 1 root root      7 Nov  1 20:47 /dev/xvda -> nvme0n1
lrwxrwxrwx 1 root root      9 Nov  1 20:47 /dev/xvda1 -> nvme0n1p1
```
