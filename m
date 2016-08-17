From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciinema: init at 1.3.0
Date: Wed, 17 Aug 2016 20:31:02 +0000
Message-ID: <17807.c240538058@nixpkgs.nixlore.dev>
In-Reply-To: <17807@nixpkgs.nixlore.dev>
References: <17807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17807#issuecomment-240538058
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. 

When contributing Python packages, please always check whether the tests are run.
In this case the test runner reports 0 tests were run. It happens often that the default test runner doesn't find tests, either because the test runner is invoked incorrectly (e.g. it actually needs a different test runner), or there simply aren't any tests. In the last case, tests should be disabled with `doCheck = false`. Furthermore, when tests are disabled a comment is welcome explaining why the tests were disabled.
