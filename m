From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Wed, 30 Apr 2014 19:41:01 +0000
Message-ID: <1903.c41840599@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-41840599
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas, @iElectric and also others can you check out new refactored verison of pypi2nix: https://github.com/offlinehacker/pypi2nix (yes new format is supported)

Currently it packages big packages like sentry, celery and similar without of problems(including tests). Of course you need to do overrides(also in generation phase), because a quality of python package managment sucks, but my pypi2nix supports it, so you can do any kind of kung-fu with packages, like adding dependencies, removing them, changing them, changing source,... in generation phase and later in nix. **I use it in production on one of projects, it works  great** :)  Especially look into examples folder for example input specs.

@garbas can you add **buildout version parsing support**, there's a function mockup already :)

It still needs some works, like support for differential generation, better test coverage, detection and repair of dependency cycles, bulidout support, but besides that i think it works great :)
