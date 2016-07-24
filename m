From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Multi-package development environments
Date: Sun, 24 Jul 2016 07:12:42 +0000
Message-ID: <10902.c234762119@nixpkgs.nixlore.dev>
In-Reply-To: <10902@nixpkgs.nixlore.dev>
References: <10902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10902#issuecomment-234762119
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember stumbling on that, too. Often one or both don’t build (because you are working on them).

Is the code above functional or pseudo-code? Maybe you can submit a PR, then I’m sure peti will comment on it. :)

I making `env` composable would be the “functional” solution: Combining `pkg1.env` with `pkg2.env` to create another env.
Otherwise that new function combining a list of packages is the end of the line again (since the resulting env can’t be reused except from nix-shell).
