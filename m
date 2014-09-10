From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added sloc
Date: Wed, 10 Sep 2014 21:20:30 +0000
Message-ID: <3803.c55184849@nixpkgs.nixlore.dev>
In-Reply-To: <3803@nixpkgs.nixlore.dev>
References: <3803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3803#issuecomment-55184849
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that this way gets us a separate definition of coffee-script etc. inside the package?

yes

> I would count this as a drawback…

yes, it's not pure but since I cannot define the needed version of a package it's much more save to use a separate one.
If it would be possible to define versions like this:

``` nix
deps = [ pkg.nodePackages.commander@2.0.0 pkg.nodePackages.async@0.9.0 pkg.nodePackages.cli-table@0.3.0 pkg.nodePackages.readdirp@1.1.0 ];
```

I'd use it. But even then this wouldn't help because often there are sub-dependencies with different versions :-\
