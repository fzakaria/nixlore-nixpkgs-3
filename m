From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-bootchart
Date: Mon, 08 Aug 2016 07:07:58 +0000
Message-ID: <16902.c238157563@nixpkgs.nixlore.dev>
In-Reply-To: <16902@nixpkgs.nixlore.dev>
References: <16902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16902#issuecomment-238157563
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, seems working to me (and provides interesting statistics).

@edolstra, what do you think of enabling `SCHEDSTATS` and `SCHED_DEBUG` by default?

Copying my reasoning from the head post:  `SCHEDSTATS` is already enabled in Ubuntu (tested first-hand), Fedora (as per [this bug](https://bugzilla.redhat.com/show_bug.cgi?id=1013225)) and Arch ([config](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config.x86_64?h=packages/linux)). People at Fedora's bugtracker suggest that there's no visible performance impact, and this generally seems useful.

Same with `SCHED_DEBUG` ([Arch](https://bugs.archlinux.org/task/10467), [Fedora](http://pkgs.fedoraproject.org/cgit/rpms/kernel.git/tree/config-generic?id=e9fda3244bf8a24d8413946529cc6134ca0bd802#n5202) and [Ubuntu](https://bugs.launchpad.net/ubuntu/+source/lxc/+bug/1549391), the latter also showing some security concerns over this option related to containers).

Quoting security concerns about `SCHED_DEBUG` from the whitepaper mentioned in the bug report:

> While exploring unprivileged containers, the author discovered an interesting info-leak: the 
> ‘/proc/sched_debug’ file. This pseudo-file allows an unprivileged user to view debug information for the Linux scheduler, and is not PID-namespace aware. As such, it discloses the names and PIDs of all processes running on the system (and even what their task group (cgroup) is, making it easy to identify other containers on the system and what container system is in place). The author reported this info-leak to both Docker and LXC [59], and it was then patched in Docker [60].
