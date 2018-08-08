From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:16:38 +0000
Message-ID: <44657.c411537822@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411537822
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the goal to eventually move all packages out of pkgs/top-level/python-packages.nix -> pkgs/development/python-modules/...?

Yes, and I think more than 2/3 have already been moved.

> pypi archives most of the time do not have all the tests and setup. Is it good form to use the github repository instead? At least here we can run all the tests

Fetching from GitHub has the disadvantage that our batch upgrade script won't work until https://github.com/NixOS/nixpkgs/pull/41149 is done. I sometimes open upstream PRs to add tests to the tarball, e.g. https://github.com/ethereum/eth-hash/pull/20.
EDIT: However, if you prefer to do so and intend to maintain the packages, there's no problem with using `fetchFromGitHub`. For the packages that I'm maintaining, I usually add GitHub's `releases.atom` to my RSS reader.
