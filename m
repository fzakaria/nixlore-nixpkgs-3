From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Mon, 07 Dec 2015 06:46:29 +0000
Message-ID: <11480.c162426368@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162426368
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou yep this looks like the problem. Have you already tried rebuilding your system with either `programs.ssh.startAgent = true` or systemd 228? If one of these fixes gnome for you we might have found the problem for that. Then we should rename the issue to something like systemd 227 is broken and start working on that one.

I am however glad that I am not the only one with this problem. I first thought that something on my computer was broken cause I didn't had this issue on any of my servers. Currently I am trapped in an unfulfilling chain where I do recompile my whole system for a day just to find out that something else fails afterwards and I do have to start over again.

Maybe others are having problems too and haven't noticed it yet. Although this bugs implications are pretty severe most of its effect does only show in small details all around the place (as long as nothing as big as your desktop fails). For me starting X and getty is delayed, setuids arent working (`su`, `ping`) and nixos-containers seem to broken as well (not sure if this is connected to this).
