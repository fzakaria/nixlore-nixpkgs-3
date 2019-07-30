From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Tue, 30 Jul 2019 16:33:56 +0000
Message-ID: <65001.c516496223@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516496223
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `TimeoutStartSec = "1min";`, but it still fails.

It works with `TimeoutStartSec = "10min";`!

So it should be configurable, when even a very small container needs such a big value.

But i'm not sure if this is a reliable solution. The load was up to 216 at boot!

But the system was started in 6 minutes, with the workaround it took 27 minutes!

```
[root@targets-host:~]# systemd-analyze blame
    6min 33.401s container@target28.service
    6min 32.637s container@target95.service
    6min 32.246s container@target41.service
    6min 31.710s container@target14.service
    6min 31.183s container@target42.service
    6min 31.088s container@target17.service
    6min 17.311s container@target100.service
    6min 15.803s container@target61.service
    6min 14.843s container@target22.service
    6min 14.391s container@target45.service
    6min 13.263s container@target55.service
    6min 12.078s container@target39.service
    6min 12.044s container@target46.service
    6min 10.918s container@target65.service
    6min 10.196s container@target4.service
     6min 9.849s container@target5.service

```
