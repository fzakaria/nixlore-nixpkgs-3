From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move go & ruby dependencies into go-packages.nix & ruby-packages.nix
Date: Sat, 29 Dec 2018 12:25:06 +0000
Message-ID: <52595.c450489376@nixpkgs.nixlore.dev>
In-Reply-To: <52595@nixpkgs.nixlore.dev>
References: <52595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52595#issuecomment-450489376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with the packaging of most languages, a package lists it's abstract dependencies, and a resolver is used to generate a set of concrete dependencies. With this approach, it's quite common applications may use different versions of dependencies. While we can handle one part easily with our store paths, the question is how to store the names, versions, urls and hashes of these packages.

With the lock file approach, one typically generates an expression containing all dependencies, per package. Now, we could have an index listing all combinations of names and versions, but these tend to get way too big. Therefore, I think we need to find a generic way to generate sets per package, **and then be able to join them** in order to reduce maintenance in case patches are needed.

For that to happen, packages that require these types of dependencies, should declare so. We could then have an update script that, e.g., finds all Go applications, generates their dependency sets, and merges them.

I think it makes sense to generate a Nix expression for every application, however, we should have a way of *joining* expressions.

Related thread on generated data in Nixpkgs: https://github.com/NixOS/nixpkgs/issues/15480
