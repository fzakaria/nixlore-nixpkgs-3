From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async_generator: fix build on python3.5
Date: Mon, 12 Nov 2018 22:54:52 +0000
Message-ID: <50285.c438058136@nixpkgs.nixlore.dev>
In-Reply-To: <50285@nixpkgs.nixlore.dev>
References: <50285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50285#issuecomment-438058136
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the problem. The issue is a circular dependency that the `checkPhase` of `async_generator` requires `pytest-asyncio`. `pytest-asyncio` requires `async_generator` if `python_version == 3.5`. 

My suggestion is that tests should be disabled for `async_generator`if python version == 3.5. Additionally `pytest-asyncio` needs to add `async_generator` as a propagatedBuildInput` if version == 3.5. This can be done using `lib.optionals isPy35`.
