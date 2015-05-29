From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal.mkDerivation shouldn't copy over dist/
Date: Fri, 29 May 2015 20:18:30 +0000
Message-ID: <3112.c106924725@nixpkgs.nixlore.dev>
In-Reply-To: <3112@nixpkgs.nixlore.dev>
References: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112#issuecomment-106924725
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally my own solution is to use `fetchgitLocal` which means dirty tree never causes spurious rebuilds of other projects and stuff like `dist` doesn't get copied. Of course there are cases where this doesn't do what you want but it works for me.

In general I agree with peti in that if someone really cares then they can just filter themselves when addressing the local dep.
