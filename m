From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools_scm: 1.15.0 -> 1.15.6
Date: Wed, 13 Sep 2017 07:15:17 +0000
Message-ID: <25581.c329080286@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581#issuecomment-329080286
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

84c6e6b4d708faae843ea00a2335dd80b57fd107 is in, but it doesn't include the extra dependencies.

Adding `git` as `propagatedBuildInput` is fine, but adding `mercurial` is not due to the mentioned isolation.
Although, a good solution that will work is replacing in the following file calls to `git` with the full path, and the same in for `mercurial` in https://github.com/pypa/setuptools_scm/blob/v1.15.6/setuptools_scm/hg.py.

If you want to pursue this I suggest you ask @RonnyPfannschmidt if he is willing to introduce `GIT = 'git'` and `HG = 'hg'` so that we only need to replace those two lines with full paths.
