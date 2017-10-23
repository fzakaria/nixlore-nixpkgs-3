From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Mon, 23 Oct 2017 17:16:10 +0000
Message-ID: <30517.c338731207@nixpkgs.nixlore.dev>
In-Reply-To: <30517@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#issuecomment-338731207
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased onto latest master which should fix the build.

> Yeah, I think this is a decent compromise. I would prefer a name more along the lines of allowXSessionFile or allowXSessionOverride but it doesn't really matter.

I don't like this as setting a DM/WM doesn't prohibit overriding the XSession file. The only reason why this option exists is to "tell" Nix whether plain X sessions without a DM/WM are allowed.

>  (only just have time for making short responses from my phone when traveling tbh, if you're curious)

ok, I'll try to summarize it for you: I added an option `services.xserver.plainX` (default=false) which allows to set neither a WM nor a DM if true.
