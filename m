From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Mon, 29 Jul 2019 16:17:57 +0000
Message-ID: <65001.c516059508@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516059508
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a solution: https://unix.stackexchange.com/a/445586

**TimeoutStartSec** is the default timeout for a systemd unit. It is **15 sec by default**. It don't surprises me that the containers are not able to start in that time.

```
[root@targets-host:~]# systemd-analyze blame
   27min 44.754s containers.service
         15.480s container@target1.service
         14.730s container@target97.service
         14.479s container@target95.service
         14.387s container@target94.service
         14.205s container@target98.service
...
```

I would set `TimeoutStartSec` to `60s` for the container services. Maybe make it configurable like other NixOS services?

I will test that and create a PR if there are no objections.
