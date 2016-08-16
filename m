From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd can't boot system without video out (stage-1-init dies)
Date: Tue, 16 Aug 2016 22:14:59 +0000
Message-ID: <17765.c240256559@nixpkgs.nixlore.dev>
In-Reply-To: <17765@nixpkgs.nixlore.dev>
References: <17765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17765#issuecomment-240256559
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess not, oops. I had assumed my only change of adding /dev/console was the fix, when in fact the fix was to not load an initrd at all. Looks like I'll need to find the reason why the initrd stage-1-init.sh doesn't even run, given only the very limited detail of the original dmesg output I posted. I think I may just skip using the initrd entirely.

In either case, it'll likely be down to some system-specific config I need on my end, so I'll close the issue. Thanks for the help.
