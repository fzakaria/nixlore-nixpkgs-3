From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xephyr is broken
Date: Sun, 24 May 2015 14:43:04 +0000
Message-ID: <7971.c105021707@nixpkgs.nixlore.dev>
In-Reply-To: <7971@nixpkgs.nixlore.dev>
References: <7971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7971#issuecomment-105021707
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like the same error that caused xpra to be broken for a while (or since ever?). xpra was fixed by some patching/wrapping in the nix expression. But the real cause is deeper within some xorg nix expression I think.

I once tried to figure it out, and AFAICT there is a cyclic build dependency between some xorg modules which is currently solved by wrapping the "further out" deps (like xpra), instead of fixing the initial build cycle in a pure manner. I'm no xorg build expert, so in the end I didn't solve it :-(
