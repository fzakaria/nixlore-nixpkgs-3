From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-bootchart
Date: Thu, 08 Sep 2016 23:46:12 +0000
Message-ID: <16902.c245776985@nixpkgs.nixlore.dev>
In-Reply-To: <16902@nixpkgs.nixlore.dev>
References: <16902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16902#issuecomment-245776985
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've attempted this on my own before being told by @groxxda about your PR... Not sure why my PRs search for bootchart didn't find anything at the time :/

Regardless, it might be worth your time looking it up: https://gist.github.com/RamKromberg/21f64797e972564139c8ac84c364b943. I put some extra work into the conf file that might be worth your time... Mostly copy pasted off the man pages but still more convenient I should hope.

Regarding the security concerns, it's a question of models: Old school Unix model allows unprivileged users to _ps_ all processes so that's not a problem.

Linux PID namespaces enable security models but aren't a security feature per say. Docker decided to obscure _/proc/sched_debug_ as part of their security model (https://github.com/docker/docker/pull/21263) while LXC followed the UNIX model and decided against it (https://bugs.launchpad.net/ubuntu/+source/lxc/+bug/1549391). Each had their own reasons which really have nothing to do with what Nix, as a host system, should concern itself with.

Now, as for _nixos-container_, I believe it's following the UNIX model like LXC. Either way, it's, again, up to _nixos-container_ to decide what to expose and follows, rather then determines, what flags the kernel is built with.

Well, that's my two cents. I probably wasted my time on the module so at least I got to sneak in a word on the security thing :D
