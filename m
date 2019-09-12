From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ntp subsystem tweaks
Date: Thu, 12 Sep 2019 15:40:53 +0000
Message-ID: <68516.c530884502@nixpkgs.nixlore.dev>
In-Reply-To: <68516@nixpkgs.nixlore.dev>
References: <68516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68516#issuecomment-530884502
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we have tests for ntp couldn't find any ? looks good

Unfortunately not. :( It's hard to do anything other than just "make sure daemon starts and runs for a while", because QEMU VMs do not have network connectivity or upstream pools to sync with. QEMU timers are fairly inaccurate by default; I've seen upwards of ~5s deltas between two NixOS VMs in terms of clock skew, immediately after boot.

There is one test we could write, I suppose: starting up one NTP machine in a NixOS test with a "freestanding clock" that just synchronizes to nothing, and then having a few other NixOS machines synchronize to that remote NTP daemon. The original machine would have some weirdly inaccurate clock, while the remaining machines would, theoretically, stay in sync. But again, this is essentially just "start and run daemon for a while", with a little cherry on top. I'm not sure what actual invariants we would want to check for, but I'm open to ideas...

Because only Chrony has been modified in this PR, I have tested it manually.
