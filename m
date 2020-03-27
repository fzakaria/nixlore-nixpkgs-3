From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: Switch to Python 3
Date: Fri, 27 Mar 2020 14:35:23 +0000
Message-ID: <75877.c605034416@nixpkgs.nixlore.dev>
In-Reply-To: <75877@nixpkgs.nixlore.dev>
References: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877#issuecomment-605034416
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this didn't work as well as I hoped.

My new approach is to switch SCons to Python 3 but continue to build all failing packages with Python 2 for now. Then we can use subsequent PRs to either mark deprecated/unmaintained packages as broken or fix the build with Python 3 if the package is still relevant.

I used the suggestion of @FRidh:
> Otherwise, maybe adding a Python2 version of scons as well. E.g. in its passthru so it won't show up in the top-level package set.

Though my implementation is a bit hacky :o

@jonringer @FRidh: Is the current approach still ok? If so I could run `nixpkgs-review` again to verify this doesn't cause any additional build regressions and run a few manual tests and then it should basically be ready to be merged.

@jonringer if your testing offer still stands that'd be welcome :)
