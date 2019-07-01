From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: 1.5.2 -> 1.7.0
Date: Mon, 01 Jul 2019 02:34:58 +0000
Message-ID: <63972.c507095277@nixpkgs.nixlore.dev>
In-Reply-To: <63972@nixpkgs.nixlore.dev>
References: <63972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63972#issuecomment-507095277
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume that the merge will be blocked until those are fixed, then.

I can bypass that locally by disabling the `checkPhase` of `pytest-mock`. 
Then I can  review this properly `watson`.

> Just to ensure that I've understood it correctly: The package is located in pkgs/applications/office/watson, and it is declared in nixpkgs at pkgs/top-level/all-packages.nix:20820 under the name watson. The name td-watson is merely a PyPI detail to build this package.

Yes that's correct. However I usually advise people to normalize `pname` to something expected here, `watson`, and then give `fetchPypi` `td-watson`.
