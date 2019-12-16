From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Mon, 16 Dec 2019 22:18:42 +0000
Message-ID: <75796.c566270904@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566270904
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think integration tests are often the more useful kind for distro purposes. Out of the failing tests just one actually tests a number to a too-high precision. The others test a function that is supposed to determine or set the precision, so that is either a real failure or a wrong assumption about python data types.

I'd be careful when disabling a subset of the tests. Who knows, maybe in the future most new tests will be doctests. Once we have disabled them, its unlikely that we'll re-enable them in the future. I think it would be better to disable the tests conditionally (either just those failing tests, or all tests on aarch64).
