From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Sat, 23 Sep 2017 15:16:30 +0000
Message-ID: <29108.c331642034@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-331642034
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm strongly opposed to this. I don't want to promote this kind of API.

I'd propose renaming `patchPhase` to `postPatch` which is the way it should be and then you can use `overrideDerivation`/`overrideAttrs` to add custom patches. There is no need to add a config parameter for this because on could argue the same for each and every package causing huge bloat.

Sorry for not stating this earlier but this PR had slipped past me.
