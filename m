From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git tags for NixOS releases
Date: Thu, 01 Oct 2015 05:52:48 +0000
Message-ID: <9009.c144627981@nixpkgs.nixlore.dev>
In-Reply-To: <9009@nixpkgs.nixlore.dev>
References: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009#issuecomment-144627981
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clear up a thing here.

I'm not generally in favor of tagging the branch split with the final release tag, because it _isn't_ the final release point. (We could of course create an -rcX tag there, but that's a different thing and something that can be discussed later.) What I wanted to point out in https://github.com/NixOS/nixpkgs/commit/f8785253d76b2d8f7d984dde4245e4813e7f1057#commitcomment-13044824 was that "nixos-version" already indicated that the release had happened (that's the root of the issue), and that "git describe" should align with "nixos-version".

So now that the tag has been made, do we update "nixpkgs.revCount - 67824" to correspond with the tag? It's a bit ugly to reset the nixos-version number like that, but isn't it better than having the discrepancy?
