From: "totaam" <totaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run xpra using Xdummy in parallel with desktop X environment
Date: Sat, 20 Jul 2019 06:27:33 +0000
Message-ID: <24652.c513441482@nixpkgs.nixlore.dev>
In-Reply-To: <24652@nixpkgs.nixlore.dev>
References: <24652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24652#issuecomment-513441482
X-GitHub-Login: totaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running xpra in vms, where I also enabled mmap(so it's zero copy) and still experience some minor latency

mmap is not possible with vms.
Try vsock / ivshmem to speed things up.

Most latency issues should have been resolved since xpra 2.5.x
