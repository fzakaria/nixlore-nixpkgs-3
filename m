From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-aiohttp: disable tests
Date: Sat, 03 Feb 2018 09:25:11 +0000
Message-ID: <34529.c362793263@nixpkgs.nixlore.dev>
In-Reply-To: <34529@nixpkgs.nixlore.dev>
References: <34529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34529#issuecomment-362793263
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Ran 0 tests` is undesirable because it can mean that
- tests are not available
- tests could not be found due to an incorrect test runner setup

If we know that tests are not available, then we can use the `Ran 0 tests` as an indicator for an incorrect test runner setup. Considering there are various ways test runners are invoked this is useful.

One could then argue that, if in a later update tests were added, they would not be run. And that's correct; having `doCheck = false;` along with a comment should push the contributor/reviewer to verify whether after an update it is possible to re-enable testing.
