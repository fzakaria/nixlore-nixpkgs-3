From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 00:27:44 +0000
Message-ID: <37840.c376355430@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376355430
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>We can maybe put warnings on the originals, telling people to use these instead?

That's probably not going to work for certain cases. For instance ```unshare``` only exists in Linux AFAIK. I think it might make more sense to just refer to util-linux for that (I guess we could provide "unshare" here and throw an error on non-Linux).

There are definitely a lot more commands that we could add but are unavailable on Darwin for various reasons. For instance,  haven't been able to get pkill or pgrep to build correctly.
