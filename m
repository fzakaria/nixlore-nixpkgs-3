From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 12 Jul 2016 00:23:16 +0000
Message-ID: <3702.c231904299@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-231904299
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, you can effectively 'enable lingering globally' with `KillUserProcesses=no` in `logind.conf`.

That said, it would probably be better to just compile systemd `--without-kill-user-processes` to disable this behavior by default, as this is already being done in e.g. Arch and Debian (I think?). 

Killing daemonized user processes on logout breaks user expectations pretty hugely, and is really only beneficial on deliberately very locked down systems (e.g. lan cafe PCs, kiosks), where it could be manually enabled if required. It would be good to have an option to explicitly enable this behavior, as well as options for per-user lingering for those who want to use them, though.

On a more general note, I'm not sure why systemd needs a new way for a program to express the desire to run beyond the lifespan of the current session, in the form of `systemd-run`. We already have `daemon()`.
