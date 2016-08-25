From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Thu, 25 Aug 2016 14:14:24 +0000
Message-ID: <17699.c242401754@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-242401754
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does buildbot need the plugins during build-time of the package to support the features provided by the plugins, or is it like any Python package and you can add the functionality by installing the plugin after buildbot has already been build? 

The reason I am asking is that if it doesn't need the plugins during build time, then they shouldn't be added as dependencies of the package. A cleaner option is in that case would be to use a `python.buildEnv`/`python.withPackages` solution.

Just after I typed the above I read again about `www` and the circular dependency so I guess the plugins are really needed during build-time.

Anyway, aside from the small comments I would say its good to go :+1:
