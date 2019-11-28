From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange `No space left on device` even though there is?
Date: Thu, 28 Nov 2019 19:53:33 +0000
Message-ID: <74524.c559593027@nixpkgs.nixlore.dev>
In-Reply-To: <74524@nixpkgs.nixlore.dev>
References: <74524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74524#issuecomment-559593027
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran out of inodes it seems...
```
[root@nixos:/]# df -ih
Filesystem     Inodes IUsed IFree IUse% Mounted on
devtmpfs         789K   419  788K    1% /dev
tmpfs            790K     1  790K    1% /dev/shm
tmpfs            790K  1.1K  789K    1% /run
tmpfs            790K    39  790K    1% /run/wrappers
/dev/sda2        1.6M  1.6M     8  100% /
tmpfs            790K    18  790K    1% /sys/fs/cgroup
/dev/sda1           0     0     0     - /boot
tmpfs            790K     6  790K    1% /run/user/175
tmpfs            790K     7  790K    1% /run/user/1000
```

Found that info here: https://discourse.nixos.org/t/surprise-build-error-no-space-left-on-device/3402/3
