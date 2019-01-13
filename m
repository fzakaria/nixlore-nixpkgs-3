From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Sun, 13 Jan 2019 20:04:08 +0000
Message-ID: <53433.c453861032@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-453861032
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't report the `MonadFail` issue because it seemed like anyone who tried with LTS 13.x would immediately run into it, and I didn't want to presume what upstream's timeframe was for that update.

Well, they cannot know that people are having problems because of this issue unless people tell them that they *are* having problems. If no-one contacts upstream about this, then it looks to them as if no-one cared about building darcs in a recent environment and that supporting that use-case might not be important. It's fine to remedy those kinds of issues in Nixpkgs, locally, but IMHO it's far better to get them fixed them on Hackage. Communication with upstream oftentimes goes a long way towards that end.

> I didn't report the `darcs.1 ... does not exist` issue upstream because it's not clear to me what it's even complaining about (a man page, maybe??), so I didn't know if it was nix-specific or not.

The build process assumes that file would exist, but it does not. That might be an Nix-specific issue or it might not be. It's hard to tell without knowing what darcs' build system does exactly. I would assume that upstream knows best and they can quickly point us into the right direction trying to figure this out.
