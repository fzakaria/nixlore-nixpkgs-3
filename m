From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Sun, 28 Jun 2015 11:47:29 +0000
Message-ID: <5200.c116262903@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-116262903
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what about instead executing the window manager from a login
> shell? I suppose that's up to the session manager? Perhaps this is a bug in
> there?

This might be considered a bug in NixOS indeed, as the slim module executes shell without the `-login` flag. On the other hand, NixOS’s xsession sources `/etc/profile` itself and _that_ might be the reason, why `-login` is ommited. See my comment in #8538 for details.

I believe this part of NixOS is somewhat old (2009/2010). The `. /etc/profile` line was added in 2012 to make gpg-agent work, as the commit message claims. So I’d say all this stuff is a little bit random and can be improved considerably.
