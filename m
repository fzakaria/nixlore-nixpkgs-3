From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Stop writing to obsolete /proc/sys/kernel/hotplug
Date: Tue, 10 Feb 2015 16:04:22 +0000
Message-ID: <6282.c73726006@nixpkgs.nixlore.dev>
In-Reply-To: <6282@nixpkgs.nixlore.dev>
References: <6282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6282#issuecomment-73726006
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, we clear that file to prevent the kernel from trying to call `/sbin/hotplug`. A quick look at the kernel sources suggests that this is still required. (Though we could also clear `CONFIG_UEVENT_HELPER_PATH` at build time, I think.)
