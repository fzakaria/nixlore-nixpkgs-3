From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: fix build
Date: Tue, 07 May 2019 23:27:04 +0000
Message-ID: <61110.c490290375@nixpkgs.nixlore.dev>
In-Reply-To: <61110@nixpkgs.nixlore.dev>
References: <61110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61110#issuecomment-490290375
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace yep I noticed that after a little bit, I've fixed that locally but have now run into a problem that I don't know how to solve. `Faker` depends on `more-itertools<6.0.0` which I can handle here, but then I run into an issue that `pytest` depends on `more-itertools` too and will cause a clash because its using the packaged 6.0.0. I'm stumped on how to fix.
>
> Pushing what I have now.

`more-itertools` is just a testing dependency if I'm understanding this correctly.
What kind of failures would result if we used the `6.0.0`, assuming that's why they've enforced the pin?

I'm partial to just patching this away because it's just for tests. Also note we've already patched the pin for `pytest` in `postPatch` so we couldn't do worse.

Edit: the pinning for `more-itertools` was for `python2.7` compat
> https://github.com/joke2k/faker/blob/31fefaee58141498d2ab8a1a07cbb836a7501613/CHANGELOG.rst#103---12-march-2019

And we use `5.0` `more-itertools` with python2.7 (see `python-packages.nix`)
