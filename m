From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-chromiumos: remove 3.14
Date: Sun, 23 Apr 2017 13:40:18 +0000
Message-ID: <25146.c296444131@nixpkgs.nixlore.dev>
In-Reply-To: <25146@nixpkgs.nixlore.dev>
References: <25146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25146#issuecomment-296444131
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc, yes, I still use this kernel, but I don't mind of removing it.

There are at least two alternatives to `v3.14` kernel:
- chromiumos kernel `v3.18` [1]
- linux-samus kernel [2]

The first one builds and runs fine, but there is no sound support at all.
The second one requires some adjustments as when I tried it, not everything worked as smoothly as in chromuim's `v3.14`. I think this is the only proper alternative.

Fortunately, soon I'll have enough free time to look closely at it and finally get rid of `v3.14` on my machine. This PR is a good call to action :)

FWIW, I still use very old version of `nixpkgs` as there were some changes in hardware detection at stage 1. And since I load the system from an external hard drive, it becomes unusable for me. (Loading from the internal drive should be fine.) That is another reason against `v3.14` kernel.


[1] https://chromium.googlesource.com/chromiumos/third_party/kernel/+/chromeos-3.18
[2] https://github.com/raphael/linux-samus
