From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 15 Aug 2016 21:52:16 +0000
Message-ID: <17501.c239940907@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-239940907
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting closer! :)

My confusion is reduced to: _since these are system utilities and require privileges to do their work (this makes perfect sense), and since nix strips them of these privileges when they are installed, then, how do they manage to function at all on nix?_

I'm certainly not going to dispute your wisdom on this topic. Hell, I am still trying to understand how nix even works. In any case, I believe we already need to weaken grsecurity's chroot hardening for nix builds to work at all, so one more dent in it here is probably acceptable to the wider world. And maybe one day someone will figure out how to fix it all in one go.
