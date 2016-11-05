From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sat, 05 Nov 2016 16:34:46 +0000
Message-ID: <10851.c258622923@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-258622923
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh ,

> what sort of fixes are holding up a working demo?

There is no mandatory fixes but this would be a nicer experience to demo a larger set of fixable packages.

From the infrastructure, the main blocker for getting a working demo is to get the `security-updates` branch built in Hydra, i-e making rules to build the base branch and merge it with the security branch.

Then, we need some task-force to get some fixes (or dummy fixes) applied in the `security updates` branch.

The static analysis is only a tool made to highlight the parts which would not work properly.  I have not yet measured, but I would expect that we have already have a large number of packages with no issues.  Among the prerequisite are that I should write some tests to ensure that we can successfully update real packages such as openssl.

> Anything that actually breaks the mechanism?

The mechanism can already be tested locally.  For that you need to check out the `security-updates` branch twice, in 2 different directories, and call the `default.nix` file from one with a `quickfixPackages` argument which imports the `pkgs/top-level/index.nix` file of the other. The other directory contains all the program which have security patches.

Currently, we could merge the security-updates branch as-is, as the patching mechanism is disabled unless the `quickfixPackages` argument is provided.

> Or is it that you're trying to fix all of nixpkgs of static analysis errors?

That is something that I would hardly be able to complete alone.  Writing documentation to explain how to fix them would be hard as people tend to innovate every-time they write new packages.

One of the restriction of the security-updates branch is that all packages should use `callPackage`, and that `callPackage` should provide all the input of the package.  We should not use `callPackages`, as this suggest that people can use `rec` to get other packages, instead of getting them from the arguments of `callPackage`.
