From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 24 May 2020 22:15:45 +0000
Message-ID: <80528.c633308519@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-633308519
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That has been fixed quite some time ago by the reverts.

This is evidence that a Darwin user is still encountering this issue, which is troubling but I have no idea why is that.

@amckinlay I'm sorry to hear about your experience, but unfortunately this issue is a nasty one which I think most of the involved consider it "upstream's fault". The discussions and comments above should explain it more thoroughly, but basically, we are stuck because of: https://github.com/luarocks/luarocks/issues/509 and/or https://github.com/luarocks/luarocks/issues/339 . Note that we are also stuck with Luarocks 3.2.1 because updating it will break Neovim for all of us. See https://github.com/luarocks/luarocks/issues/1155 .

Even if we'd try to solve this without waiting for upstream, a cleaner fix (then this PR) is orthogonal to some other big changes to Nixpkgs:

- https://github.com/NixOS/nixpkgs/pull/85103
- https://discourse.nixos.org/t/structured-cmakeflags-attrs/6261 
- https://github.com/NixOS/rfcs/pull/13

And more... :disappointed:
