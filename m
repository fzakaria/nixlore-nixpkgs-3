From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: update modalias to match cpu type
Date: Sat, 17 Sep 2016 01:42:29 +0000
Message-ID: <18680.c247741919@nixpkgs.nixlore.dev>
In-Reply-To: <18680@nixpkgs.nixlore.dev>
References: <18680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18680#issuecomment-247741919
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, forgot to also mention that "dev-random.device" also seems fine by systemd:

```
# systemctl status dev-random.device
● dev-random.device - /dev/random
   Follow: unit currently follows state of sys-devices-virtual-mem-random.device
   Loaded: loaded
   Active: active (plugged) since Fri 2016-09-16 22:55:09 UTC; 2h 43min ago
   Device: /sys/devices/virtual/mem/random

Sep 16 22:55:09 ip-172-31-30-22.us-west-2.compute.internal systemd[1]: Found device /dev/random.
```
