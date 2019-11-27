From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chef-dk is broken and missing some utils
Date: Wed, 27 Nov 2019 09:35:39 +0000
Message-ID: <70171.c559007480@nixpkgs.nixlore.dev>
In-Reply-To: <70171@nixpkgs.nixlore.dev>
References: <70171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-559007480
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericnorris So what seems to happen is that bundlerEnv is two different things depending if you have a `name` or a `pname`.

Maybe there's a bug in there somewhere: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundler-env/default.nix#L38-L60

But I made PR's to revert to using `name` instead for now.
