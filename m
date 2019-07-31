From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Wed, 31 Jul 2019 14:10:09 +0000
Message-ID: <65001.c516865599@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516865599
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `StartupCPUWeight = 10`, but the load was not lower. It got up to 262!

```
[root@targets-host:~]# systemd-analyze blame
    6min 40.747s container@target74.service
    6min 39.893s container@target2.service
    6min 39.781s container@target23.service
    6min 39.551s container@target46.service
    6min 39.027s container@target77.service
    6min 38.992s container@target5.service
    6min 38.884s container@target18.service
    6min 38.214s container@target57.service
```
