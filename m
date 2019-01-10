From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: fix build
Date: Thu, 10 Jan 2019 22:48:56 +0000
Message-ID: <53722.c453286087@nixpkgs.nixlore.dev>
In-Reply-To: <53722@nixpkgs.nixlore.dev>
References: <53722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53722#issuecomment-453286087
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say no in this case. `buildPython{Package.Application}` is designed to create a Python package using `setuptools` to build. In this case [waf](https://waf.io/book/) is used. However I'm not entirely sure whether it fits into `pythonPackages`, but that's out of scope IMHO.
