From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Wed, 07 Oct 2015 21:18:12 +0000
Message-ID: <10250.c146332479@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146332479
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh `platforms` isn't just used for hydra, though:
```
$ nix-build --no-out-link -A pythonPackages.appnope '<nixpkgs>'
error: Package ‘python2.7-appnope-0.1.0’ in ‘/home/tim/dev/nix/nixpkgs/pkgs/development/python-modules/generic/default.nix:65’ is not supported on ‘x86_64-linux’, refusing to evaluate.
```
This is why I needed to remove `platforms.linux` (in this PR) to get ipython building on darwin.

I'm happy to add it if it's necessary, but it seems like it isn't, and might confuse people if we start doing that now - currently all of the `disabled` expressions this file are for specific python versions / interpreters, even though there are plenty of packages with limited `platforms`.
