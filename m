From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.kubernetes: 9.0.0 -> 10.0.0
Date: Tue, 06 Aug 2019 08:00:32 +0000
Message-ID: <66108.c518556467@nixpkgs.nixlore.dev>
In-Reply-To: <66108@nixpkgs.nixlore.dev>
References: <66108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66108#issuecomment-518556467
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox-review pr works fine.

As far as I can tell, there is API breaking changes and it might break `python3Packages.rl-coach` (only derivation de directly depend on it).

@timokau can you check if rl-coach is fine with the python kubernetes client update ? You unpinned the kubernetes version (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/rl-coach/default.nix#L78-L80). It does not seem that this binding is a fundamental requirement.

I am waiting for you to give me a green light before I merge this one.
