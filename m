From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Stop writing to obsolete /proc/sys/kernel/hotplug
Date: Wed, 11 Feb 2015 01:14:28 +0000
Message-ID: <6282.c73818700@nixpkgs.nixlore.dev>
In-Reply-To: <6282@nixpkgs.nixlore.dev>
References: <6282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6282#issuecomment-73818700
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I'd rather get rid of the whole `CONFIG_UEVENT_HELPER*` legacy in the kernel as well. I've a patch to do just that at home, but it seems to have escaped the PR. Would that be all right?

(It was never a great design to begin with, and really doesn't seem like something that should be enabled by default anymore. From Kconfig:

> Before the switch to the netlink-based uevent source, this was used to hook hotplug scripts into kernel device events. [...] **This should not be used today**)
