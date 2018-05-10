From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: path collision between .pytest_cache
Date: Thu, 10 May 2018 02:30:30 +0000
Message-ID: <40259.c387933188@nixpkgs.nixlore.dev>
In-Reply-To: <40259@nixpkgs.nixlore.dev>
References: <40259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40259#issuecomment-387933188
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like they are both doing manual ```checkPhase``` scripts:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L5276
&
https://github.com/NixOS/nixpkgs/blob/5c2d2cbff321387bbada44ba86f7d422f53b88b7/pkgs/development/python-modules/traitlets/default.nix#L26

I wonder if they aren't needed any more?

/cc @fridh
