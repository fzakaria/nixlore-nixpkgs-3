From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Sun, 05 Jun 2016 11:54:20 +0000
Message-ID: <15917.c223809014@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-223809014
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge right now!

In the latest commit I took the vanilla i3 config and copied it to i3, changing only the name. The build still fails at the same point.
I suspect that probably `nox` messes up the file permissions, and I would argue that they would be correct during the actual build because (a) without `nox`, the PR worked both on my machine and on a clean VM, and (b) `nox` has the same problem with vanilla i3, a package that a lot of users use without any problem.

I leave the test commit for now as proof that the problem still exists with a config file that already is released. Please contact me so that I can remove it.
