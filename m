From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Wed, 08 Jun 2016 09:29:20 +0000
Message-ID: <15995.c224537343@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-224537343
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti it is compiled by `stack --nix`,  which uses `nix-shell` under the hood. This she'll misses the `ncurses` dependency. Although I am not sure what mechanism exactly Stack uses to compute the actual dependencies to include in the Nix shell.
