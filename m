From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 crashes when switching virtual desktop
Date: Fri, 03 May 2019 06:13:20 +0000
Message-ID: <60312.c488957049@nixpkgs.nixlore.dev>
In-Reply-To: <60312@nixpkgs.nixlore.dev>
References: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312#issuecomment-488957049
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry for the late reply. The actual solution is to remove all `qmlcache` dirs in `~/.cache`. 
`find ~/ -name qmlcache -exec rm -rf {} +`

I googled a bit and it seems that we probably need to support this removing on updates, especially when updating qt.
