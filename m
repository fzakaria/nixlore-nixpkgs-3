From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Mon, 21 Dec 2015 13:34:29 +0000
Message-ID: <11503.c166306875@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-166306875
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> attributes in JSON files are sorted in peculiar ways, not lexicographically. Is that by design?

Yes, the JSON library I'm using sorts by the hash of the package name. It's a stable sort, so the update diffs will still be small.

> there're no descriptions and licenses there, which is not that good.

I'm not sure how to get the license information out of the packages; I'll have to investigate further.

In the past, I have gotten description information from the packages, but Nix doesn't have full Unicode support, so it could not read all the descriptions. I removed them rather than trying to work around the problem, but I can see what it would take to fix Nix's Unicode support.
