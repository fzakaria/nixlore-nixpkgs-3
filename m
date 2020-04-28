From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Tue, 28 Apr 2020 14:40:06 +0000
Message-ID: <85875.c620649556@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-620649556
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your response!

```
[root@charon:~]# ls -al / | grep data2
drwxr-xr-x   2 root root     2 Oct 11  2019 data2

[root@charon:~]# systemctl status data2.mount
Unit data2.mount could not be found.

[root@charon:~]# ls /run/systemd/generator
local-fs.target.requires  -.mount
```

And this is with the same `hardware-configuration.nix` as in the first post.

I tried to dig through nix code to see where this gets parsed and might get filtered out, but I had no luck.
