From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Thu, 16 Apr 2020 19:59:08 +0000
Message-ID: <83474.c614864678@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-614864678
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m only a passing by (not even a real contributor yet :p ) who happened to get poked, so I’ll just give my feeling of it:
- like @aanderse I agree it’s a little dangerous to add such a big work to a release branch that is in beta (so it should by definition only get bugfixes, which all the PR’s you point to are actually @emilazy  :p )
- However you did a very big work, and the acme module in its current state is brand new: it will break many setups (I reported a new case just today for instance) even though we’re trying to limit the effect of the migration. As far as I can see your work will only add new features and no change of the existing, so it won’t break anything new (only things which doesn’t exist yet).
- The fact that the acme module is a critical one and is a bit instable makes me think that we should try as long as possible to remain even between master and release-20.03, to make subsequent fixes easier to write (it’s already not the case but it could be fixed), since they *will* come for sure

Considering that, I think it better to either merge it now or in a few weeks/months after the dust of the ACME change settles (preference for now, since it will become cumbersome to follow every change in your PR), and in any case make both the pre-release and master identical as far as the acme module is concerned.
