From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyexiv2: 0.3.2 -> 2.1.0
Date: Mon, 30 Mar 2020 07:18:28 +0000
Message-ID: <82771.c605826499@nixpkgs.nixlore.dev>
In-Reply-To: <82771@nixpkgs.nixlore.dev>
References: <82771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82771#issuecomment-605826499
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 
> ```
> Ran 0 tests in 0.000s
> ```
> 
> No tests are found. Either the test runner cannot find tests and needs to be patched, or there simply are no tests in which case the tests need to be disabled. Do include a comment explaining why the tests are disabled.

I took a look at what was going on. I'll admit I'm not 100% sure what the deal is because I am not overly familiar with how setuptools integrates with stuff like pytest, however, I suspect that it was not able to resolve the tests because its in a non-standard location (`pyexiv2/tests` vs `tests`.) Upstream, it looks like the recommended way of running the tests is by running `pytest` itself inside the folder, so I made a `checkPhase` that does this. May be possible to obsolete this by improving the upstream.
