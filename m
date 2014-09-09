From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: /dev/fuse should have fuse group
Date: Tue, 09 Sep 2014 12:33:34 +0000
Message-ID: <4011.c54961870@nixpkgs.nixlore.dev>
In-Reply-To: <4011@nixpkgs.nixlore.dev>
References: <4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4011#issuecomment-54961870
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

666 appears to be the default permission when the module is loaded:

```
[root@wendy:~]# ll /dev/fuse
crw------- 1 root root 10, 229 Aug 17 21:14 /dev/fuse

[root@wendy:~]# modprobe fuse

[root@wendy:~]# ll /dev/fuse
crw-rw-rw- 1 root root 10, 229 Sep  9 14:32 /dev/fuse
```

But it would be good to have a udev rule to set that explicitly.
