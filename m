From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: add HiddenServiceVersion option
Date: Fri, 23 Nov 2018 17:10:58 +0000
Message-ID: <50950.c441288789@nixpkgs.nixlore.dev>
In-Reply-To: <50950@nixpkgs.nixlore.dev>
References: <50950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50950#issuecomment-441288789
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> type = types.addCheck (types.nullOr types.int) (x: x == 2 || x == 3);

I think it should be

> type = types.nullOr (types.addCheck types.int (x: x == 2 || x == 3));

(Btw, grepping shows `nixos/modules/services/misc/rippled.nix` does a similar wrong thing. I fixed that one myself and added the patch to the queue.)

Also, after reading https://github.com/NixOS/nixpkgs/pull/50849#pullrequestreview-176969593 I'm now also a bit torn on whenever the default should be left to tor via `null`s, via `isDefined` or at all. But I'd say it's fine as it is.
