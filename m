From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Fri, 09 Mar 2018 13:43:31 +0000
Message-ID: <32881.c371815465@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-371815465
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uwap Steam Runtime uses Ubuntu 12.04 as a base for its libraries -- all games are supposed to be compatible with it. If any game doesn't work it's a game bug. I guess Valve won't update those libraries easily as all current games depend on their versions -- maybe Runime would be versioned depending on a game in the future.

Try `steam.override { nativeOnly = true; }` -- this will force Steam to drop Runtime and use libraries from nixpkgs instead. Beware as a lot of games break that way but if you manage to fix some please send PRs!
