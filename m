From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Fri, 17 Jul 2020 06:43:13 +0000
Message-ID: <82429.c659897664@nixpkgs.nixlore.dev>
In-Reply-To: <82429@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#issuecomment-659897664
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Do you intend to continue and finish this? Or shall I pick it up?

I started a similar work taking another approach. I did not reuse the existing mediatomb service as I don't really know what's common between gerbera and mediatomb. I generated a new conf out of the latest gerbera 1.5.0 and built from this [1]

Now I realize it's not drastically different than current `mediatomb` service though, main difference is I opened:
- a `mediaDirectories` option to allow the media directories to be inlined in the configuration
- the `transcoding` option stops hard-coding values to something unresolvable in nix/nixos
- if transcoding option to no, then the configuration about it is mostly empty
- if transcoding option to yes, well that pulls the necessary dependencies and declare those so it's actually runnable
- prefer long flag option instead of short ones in the systemd command so we can understand immediately what the command does (`-m` -> `--home`, `-e` -> `--interface`...) when looking into `systemctl status`
- etc...

I gather this could be integrated in the original mediatomb service as you did here.

I also intend to extend the currently limited import js instructions.
So users can declare their own in their service configuration (as a next step).
It's my understand that to allow better display of media directories within gerbera client (tv for example), one has to do some javascript (<- ikr?).

[1] https://gitlab.com/ardumont/nixos/-/blob/master/odroid/gerbera/service.nix

Cheers,
