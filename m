From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: support python2
Date: Sun, 30 Apr 2017 14:05:44 +0000
Message-ID: <25261.c298234334@nixpkgs.nixlore.dev>
In-Reply-To: <25261@nixpkgs.nixlore.dev>
References: <25261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25261#issuecomment-298234334
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an option, but it is suboptimal because packages dependent on ipython will not be built and tested under Python 2.7, and because it is a job of each of `python*Packages` to provide a consistent set of packages: if their versions in `python2Packages` must be different from their versions in `python3Packages`, so be it.

I grant that the proposed pull request is not as generic as might be required in the future when more packages that currently support both interpreters drop support for Python 2 or Python 3, but it is better for the user and currently fulfills the intended quality of `python2Packages` and `python3Packages`.
