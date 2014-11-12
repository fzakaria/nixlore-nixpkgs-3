From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Device power management tasks
Date: Wed, 12 Nov 2014 16:11:52 +0000
Message-ID: <4951.c62743508@nixpkgs.nixlore.dev>
In-Reply-To: <4951@nixpkgs.nixlore.dev>
References: <4951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4951#issuecomment-62743508
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that all devices should default to auto unless their drivers specify
otherwise (possibly depending on kernel config?), but most of the devices on my machine
were "on" for whatever reason, hence the one-shot solution.
I did not think deeply about the wider ramifications of this ...

I think I will simply stick a custom udev rule that sets ATTRS{"power/control"}="auto" for
new usb devices into my configuration.nix and close this issue, unless there is interest in/need
for a more general solution.

The patch that re-implements the scsi link power management task with systemd instead
of using the old jobs framework might still be relevant. It should not have any functional
implications, as far as I can tell.
