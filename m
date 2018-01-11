From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 17:47:02 +0000
Message-ID: <33353.c357006198@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-357006198
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t have a strong feeling one way or the other, so I defer to your judgement. If we had a bunch of `armv7l-linux` Hydra remote builders then I would say that the benefit of having Haskell packages built for the platform would be worth the possible confusion, given how awfully slow it is to build Haskell packages on Raspberry Pi’s and the like, but as far as I know we don’t. Maybe @Dezgeg can weigh in here on how much capacity his `armv7l-linux` Hydra has. Also I believe that @grahamc is looking into getting some builders for the official Hydra, so if the situation changes, I would like to revisit this. 

For now, though, perhaps we should just add a note to the manual or wiki so that people know it’s possible to build Haskell programs on `armv7l-linux` if they override the compiler.
