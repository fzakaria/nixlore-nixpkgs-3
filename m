From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: async_generator: not available for python35
Date: Mon, 12 Nov 2018 23:00:34 +0000
Message-ID: <50271.c438059926@nixpkgs.nixlore.dev>
In-Reply-To: <50271@nixpkgs.nixlore.dev>
References: <50271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50271#issuecomment-438059926
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I commented in the PR to address this issue. It is due to a circular dependency that `pytest-asyncio` and `async_generator` have on each other for testing. You may run into more similar issues since python 35 it not heavily tested in the community right now. If you can use 36 or 37. 37 will be the default soon.
