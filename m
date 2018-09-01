From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:24:19 +0000
Message-ID: <45890.c417852854@nixpkgs.nixlore.dev>
In-Reply-To: <45890@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#issuecomment-417852854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether we really should move buildbot into python-packages

I still think that it is easier if we put it in `pythonPackages` because otherwise, multiple packages, e.g. `buildbot`, `buildbot-worker`, ... have to be overridden to use a different Python version.
However, I'm not sure whether we should put an alias in `all-packages.nix`.
Anyway, this needs a changelog entry.
