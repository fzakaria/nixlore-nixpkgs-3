From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure problem was really a user nixos setup problem!
Date: Wed, 18 Mar 2015 22:51:56 +0000
Message-ID: <6879.c83217174@nixpkgs.nixlore.dev>
In-Reply-To: <6879@nixpkgs.nixlore.dev>
References: <6879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6879#issuecomment-83217174
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok.

I found something that worked.

What I understood from the error I showed you is that the `PATH` is not rightly set once ssh connected to the dagobah box.

So, I updated my dagobah's `~/.zshenv`:

``` sh
source /etc/profile

[ -f ~/.nix-profile/etc/profile.d/nix.sh ] && . ~/.nix-profile/etc/profile.d/nix.sh
```

And now, `ssh tony@dagobah nix-env --help` works (I won't copy paste the too long result).

And also nix-copy-closure command is now working (running right now).

``` sh
# tony at lenovo in ~ [23:46:18]
$ nix-copy-closure --to tony@dagobah /nix/store/d5vgamnf1hhqd8pz8xp9vnasj4kv7xz8-haskell-xmonad-ghc7.8.4-0.12-shared
copying 13 missing paths (854.87 MiB) to ‘tony@dagobah’...
exporting path ‘/nix/store/c6qx0qffanfzrygw26k3wh8xn586dn5h-ghc-7.8.4’
```

I suppose I can close this as this is finally a problem of box setup.

What do you think?

Thanks for the help!
