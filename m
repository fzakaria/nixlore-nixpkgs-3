From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Mon, 06 Jul 2020 19:06:31 +0000
Message-ID: <84105.c654413703@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-654413703
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're mixing two things here.

The initial issue is about serial console access for a running system. That can be archieved by adding `boot.kernelParams` as described in https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-608084218.
Entering crypto keys during early boot is something different - we currently don't have systemd in initramfs yet, and gettys are spun up much later.
However, this should solve the initial issue, recovering from breaking the network configuration (which should probably be added to the manual, if it's not already).


The current existing tooling can currently only ask on one console (and which one might depend on the order). I'd consider asking on the graphical console a sane default if there's a graphical output. I didn't yet debug on how these options need to be set if you want to prefer the serial console for this question. @devhell if you want to do some experiments and contribute that to the documentation, that'd be appreciated!


Getting systemd into initramfs, and [building systemd with cryptsetup support](https://github.com/NixOS/nixpkgs/pull/66856) would allow asking for the crypto volume password using the [systemd-ask-password](https://www.freedesktop.org/software/systemd/man/systemd-ask-password-console.service.html#) mechanism, which should ask on all serial consoles - so just adding the consoles to `boot.kernelParams` should work some time in the future - but it'll still take some time till then.
