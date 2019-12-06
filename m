From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvisvgm upstream version
Date: Fri, 06 Dec 2019 18:02:05 +0000
Message-ID: <75070.c562676857@nixpkgs.nixlore.dev>
In-Reply-To: <75070@nixpkgs.nixlore.dev>
References: <75070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75070#issuecomment-562676857
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what you say, is that our dvisvgm is broken because of the incompatible ghostscript version. Then, I think, we should be fixing dvisvgm for all of our users, not just those who opt into using the separate package you propose. I would prefer to just patch the version from texlive, but, unfortunately, https://github.com/mgieseki/dvisvgm/commit/bc51951bc90b700c28ea018993bdb058e5271e9b doesn't apply cleanly, so we would have to craft our own patch or pin `texlive.bin.dvisvgm` to 2.8.1 (in this case, need to leave a TODO comment to remind to unpin for texlive 2020).
