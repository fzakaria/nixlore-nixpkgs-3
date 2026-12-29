From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: support older Python versions
Date: Tue, 29 Dec 2026 03:00:13 +0000
Message-ID: <608698.c8172408855@nixpkgs.nixlore.dev>
In-Reply-To: <608698@nixpkgs.nixlore.dev>
References: <608698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608698#issuecomment-8172408855
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Nixpkgs dropped support for Python 3.10 with 26.05, AFAIK, so all of the handling for `pythonOlder "3.11"` and sphinx 8 are probably unnecessary.~~ TIL about PyPy, which apparently still has a Python 3.10 version in nixpkgs. I'm not sure it's worth supporting sphinx 8 for it, though, especially since I'm not even certain sphinx supports PyPy. Also, #584977 is already looking to drop 3.10 support with PyPy, so it's a lot of work here to support something that's probably about to be removed anyways. I'd drop all of the `pythonOlder "3.11"` and sphinx 8 handling from this PR, personally.

Otherwise, this *looks* ok. I can try testing this locally with a nixpkgs overlay to make sure it all works, though.

Side note: I was thinking about this, and had also noticed that there seems to be a few other packages with similar problems (eg. `python311Packages.numpy` doesn't work), and I'm wondering if it would be worth it to add functionality to `buildPythonPackage` / `buildPythonApplication` to make it easier to add this sort of thing (eg. a new `versions` parameter). It's not an issue for *this* PR, but something that might be worth thinking about for a future PR.
