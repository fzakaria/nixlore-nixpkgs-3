From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Tue, 06 Jun 2017 15:25:37 +0000
Message-ID: <24692.c306522155@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-306522155
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every package that uses Prelude.sqrt would need that flag added to cabal file.

@domenkozar With "upstream" I mean the package that declares the function, not the one that uses it (that would be infeasible, users shouldn't have to rely on the implementation detail with what C function a Haskell function is implemented).

So in that case I think `base` should have that `extra-libraries: m`.

Do you think this will make any problem?
