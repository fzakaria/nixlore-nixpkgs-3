From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Thu, 09 Nov 2017 15:42:39 +0000
Message-ID: <31392.c343194308@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343194308
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix `autoreconfHook` will address this specific case. This only applies to derivations built by Autotools.

What other way do you see to resolve #31236 other than adding `autoreconfHook` to all such packages? Semantically there is no way to know that this is an Autotools project other than adding `autoreconfHook` to the derivation.

I see a problem with the fact that currently some derivations are not completely built from source and use prebuilt artifacts. As another side-effect, these derivations become dependent on source being prepared for release, i.e. `src` can't be swapped with master/trunk of the project being built, for example.
