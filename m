From: "jdagilliland" <jdagilliland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack setup` fails to compile a sanity check
Date: Fri, 13 Jan 2017 12:58:09 +0000
Message-ID: <21744.c272437429@nixpkgs.nixlore.dev>
In-Reply-To: <21744@nixpkgs.nixlore.dev>
References: <21744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21744#issuecomment-272437429
X-GitHub-Login: jdagilliland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes perfect sense. Sometimes I forget that Nix isn't all encompassing magic. However, might it make sense for me to _try_ to augment the nix expression for `stack` so that it is able to find libs installed by Nix on which it depends? I'm not sure how to do that (yet), but am willing to give it a whirl.
Or would it make more sense to try to add `~/.nix-profile/lib` to something like `$LD_LIBRARY_PATH` in my profile?

I guess if I got desperate I could `sudo aptitude install libgmp-dev` on Debian, but that feels like a cop out.
