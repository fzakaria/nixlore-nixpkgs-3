From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pandas: parallelize build
Date: Mon, 23 Mar 2020 11:00:05 +0000
Message-ID: <83004.c602523506@nixpkgs.nixlore.dev>
In-Reply-To: <83004@nixpkgs.nixlore.dev>
References: <83004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83004#issuecomment-602523506
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here are the docs I found when researching this:
- [their contributing doc on parallel tests](https://github.com/pandas-dev/pandas/blob/v1.0.3/doc/source/development/contributing.rst#running-the-test-suite)
- [their script for parallel tests](https://github.com/pandas-dev/pandas/blob/v1.0.3/test_fast.sh)
- [their script for non-parallel tests](https://github.com/pandas-dev/pandas/blob/v1.0.3/test.sh)

Since it wasn't necessary for my use-case and the "fast" tests apparently are not quite the same as the regular tests, I decided not to parallelize the tests for now. Running only the "fast" subset would probably be fine for our purposes, but verifying that and dealing with possible bugs just wasn't worth the effort for me.
