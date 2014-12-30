From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: subsitute /run/current-system/sw/bin for hard-coded /{,s}bin
Date: Tue, 30 Dec 2014 16:07:14 +0000
Message-ID: <5505.c68368968@nixpkgs.nixlore.dev>
In-Reply-To: <5505@nixpkgs.nixlore.dev>
References: <5505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5505#issuecomment-68368968
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WM: Problem is that this fix breaks it for non-nixos use.

Of course. Stupid. I (obviously) use only NixOS...

> WM: How about including a PATH somehow, or only replacing when part of nixos?

Background: I _need_ rtcwake on some old headless boxes for lack of a better option. This was the most non-invasive 6-line patch I could think of.

Using $PATH: I'm no expert on either distro-wide security or util-linux's, erm, legacy-friendly code-base. If there are no security issues I'll hack something up (see also the warning elsewhere in that file, although /sbin/shutdown isn't setuid).

Relying on NixOnly vs. NixOS seems incredibly dirty somehow? No?

> VC: I moved this to staging, as the rebuild impact is nontrivial.

I assumed as much. My little Hydra is still chugging away for nothing now...
