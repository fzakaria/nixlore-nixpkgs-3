From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Sat, 14 Sep 2019 20:23:12 +0000
Message-ID: <68687.c531510594@nixpkgs.nixlore.dev>
In-Reply-To: <68687@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#issuecomment-531510594
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using pytest4 isn't an option due to having multiple version of a package in the python ecosystem (they all get loaded on to PYTHONPATH, so you can't seperate them)

We also have multiple django and opencv versions in our package set. Also I think that this is perfectly fine if we do this for a test library: `pytest` either lands in a check phase (and I doubt that any package will require multiple `pytest` versions) or will be used as propagated build input for any pytest-related library, in that case it's IMHO the task of a maintainer to ensure that the package doesn't depend on multiple pytest versions.

Or did you find a case I'm not aware of? :) 

Otherwise I'd suggest to close the PR which reverts the introduction of `pytest_4` @JohnAZoidberg
