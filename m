From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Mon, 23 Nov 2015 21:24:48 +0000
Message-ID: <11079.c159069036@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-159069036
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually debugged this quite a while ago. The problem is that `jack1`
and `jack2` use different paths to control sockets and binaries compiled
with `jack2` try to connect to jack using the wrong address. So their
compatibility claim is void in practice.

Anyway, overriding jack2 to jack1 seemed to work at least for
zynaddsubfx. I didn't play my instrument for a while, so I'm not sure it
still works.
