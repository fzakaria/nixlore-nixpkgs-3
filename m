From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-wrapper: Wrap interpreter rather than script
Date: Sun, 24 May 2015 14:33:41 +0000
Message-ID: <7931.c105021376@nixpkgs.nixlore.dev>
In-Reply-To: <7931@nixpkgs.nixlore.dev>
References: <7931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7931#issuecomment-105021376
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to think of any downsides. I tested on a good number of packages without finding any breakage.

There are only two minor things I'm still somewhat unsure of. The first is putting the python wrapper in `$dir/.python-wrapped`. It seems more semantically meaningful to put it in `$out/bin/.python-wrapped`, but I'm not sure how this would interact with multiple invocations of `wrapPythonProgramsIn`, and it would require me to ensure that the `bin` directory actually exists. For these reasons I'm leaving the current implementation alone unless anyone has a better idea. Since the file is hidden anyway, the ugliness of putting it in `$dir` (which is usually `$out`) is not too egregious.

The second thing is the handling of EGG-INFO scripts. Should I be skipping them? Do they need to have their shebangs patched in some way?

Other than that, I believe this is ready for a merge. I think it's significantly simpler and more robust than the current approach.
