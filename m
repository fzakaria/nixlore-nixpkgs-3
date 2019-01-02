From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest: introduce runTests function
Date: Wed, 02 Jan 2019 12:27:50 +0000
Message-ID: <53142.c450851629@nixpkgs.nixlore.dev>
In-Reply-To: <53142@nixpkgs.nixlore.dev>
References: <53142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53142#issuecomment-450851629
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there a particular reason not to use a build-support hook? This would allow overrideAttrs to work as expected when disabledTests becomes an attribute of the derivation.

Regarding hooks, there are two options:
1. hook exported by the derivation, `pytest`, itself.
2. a separate hook, say `pytestRunner`.

I don't think 1) is a good solution because `pytest` may be just some dependency. Using a specific attribute for it would solve that (`mypkg.testRunner = pytest;`). At that point one might as well go for 2). 
Instead of adding new top-level attributes (such as say `disabledTests`) I prefer to put everything test-related in its own namespace. Are attribute sets exported as associative arrays?

> Can we get documentation for this function in the manual?

Of course, once we settle on the solution.
