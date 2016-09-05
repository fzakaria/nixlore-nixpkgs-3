From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: wrap mplayer
Date: Mon, 05 Sep 2016 15:19:43 +0000
Message-ID: <18171.c244770197@nixpkgs.nixlore.dev>
In-Reply-To: <18171@nixpkgs.nixlore.dev>
References: <18171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18171#issuecomment-244770197
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t know what the best default would be. In any case, I do not like
having the derivation of `smplayer` depend on which player (`mplayer`,
`mpv`, or something else) is chosen: indeed, changing the player implies
that `smplayer` is rebuilt! However, there is no need to compile it
again to change a run-time configuration option.

Thus I see the issue as follows. On one hand we would like a good user
experience: `smplayer` should work out-of-the-box and provide a good
default (say, ensure that `mplayer` is in the `PATH` by means of a
wrapping, as it is done in your patch). On the other hand, changing the
default player should not require to recompile `smplayer`.

One approach to solve this issue would be the following: leave the
current `smplayer` derivation as it is but change its (attribute) name
to something like `smplayer-naked` (or `smplayerUnwrapped`); and
introduce a new `smplayer` derivation that wraps the old one so as to
ensure that one player is in the `PATH`.
