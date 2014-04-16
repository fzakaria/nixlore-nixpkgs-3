From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 17:33:05 +0000
Message-ID: <2021.c40627970@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40627970
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 That fact that this, unfortunately, won't solve _your_ issue doesn't mean that this proposal doesn't do any good. I was talking about the issue of different flavours of final applications, not libraries, and this proposal, indeed, does solve this issue.

Speaking about libraries, there is probably no _easy_ solution to what you are talking about. That's just how Nix works by design—enabling some option in the library doesn't change anything until you explicitly tell every single application to use that library with this option enabled.
Well, at least, this way it will be possible to have all the video players in, at least, two flavours: with minimal and with full sets of codecs. That's better than nothing, right?

Then we can, maybe, think about some kind of options respected by certain groups of packages, like having `mediaplayer.codecs.unfree` option that will trigger unfree codecs support in all the media-players at once.
