From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Sat, 18 Apr 2020 17:50:28 +0000
Message-ID: <85229.c615911872@nixpkgs.nixlore.dev>
In-Reply-To: <85229@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#issuecomment-615911872
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the approach @jtojnar has suggested here, I also really don't favor using `propagatedUserEnv`. But I'm honestly not sure, what was the margin of encapsulation and purity we even wanted out of icon themes in nixpkgs?

> The dependencies providing parent icon themes should be propagated.
> It works for indirect inheritance.
> I have also tried to fix all packages providing icon themes in nixpkgs in order to indicate the dependencies needed to find the parent themes.

I think this is something we should document in the gnome section in the nixpkgs manual.

@jtojnar do you think backporting https://github.com/NixOS/nixpkgs/pull/85229/commits/682734d8526d9cbb273c0c4d0e12aaa6ebb7897f would be a good idea for 20.03?

> Also I am not liking the number of collisions.

These collision warnings have always been annoying, :smile: even if this introduced some.
I don't think there is a way to avoid that, unless we just make it be quiet in general.
