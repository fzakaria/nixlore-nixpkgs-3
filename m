From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us segfaults at startup
Date: Mon, 10 Jun 2019 14:18:09 +0000
Message-ID: <60784.c500433396@nixpkgs.nixlore.dev>
In-Reply-To: <60784@nixpkgs.nixlore.dev>
References: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784#issuecomment-500433396
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying with the latest unstable after the previous version from 18.09 stopped working (due to zoom's server changes), and I'm running into the same problem with a segfault.

Trying the 'nix run' command it takes forever to go through the fixupPhase (100% CPU utilzation), but Zoom works this way. I'm wondering if this would work if I updated my whole system to 19.03...

Running with only a PATH, XAUTHORITY, DISPLAY, and XDG_RUNTIME_DIR (`env -i PATH=... zoom-us`) fails with the same segfault.

I'm trying to use strace, but I suspect that strace somehow doesn't track children for this process, as the last few thousand syscalls are getpid...
