From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Wed, 08 Jun 2016 18:49:06 +0000
Message-ID: <15917.c224690542@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-224690542
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz Good point. As for the i3 package, I agree that an override option might be worth considering. In particular, it makes the dependency between i3 and i3-gaps obvious for maintainers of the i3 package. On the other hand, a separate package allows to decouple version numbers (e.g. when a new i3 version comes out and i3-gaps lags behind). Besides (but that is a personal preference) I prefer polymorphism over if-then-else, and that is a lot of if-then-else expressions sprinkled over that file ;-)

As for the window-managers entry, I am not sure whether this is really helping. The fork is quite well known as i3-gaps, so from a user perspective, putting `windowManager.default = 'i3-gaps'` would seem like the obvious thing to do, much more obvious than setting a rather arcane `windowManager.i3.use-i3-gaps = true` option.
