From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 1.0.3 -> 2.0.0
Date: Wed, 15 Jan 2020 14:40:23 +0000
Message-ID: <77722.c574688900@nixpkgs.nixlore.dev>
In-Reply-To: <77722@nixpkgs.nixlore.dev>
References: <77722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77722#issuecomment-574688900
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it change our test phase? Maybe there is more or better testing available.

I would guess it only affects people using the pypi package (like if we used fetchPypi instead of fetchFromGitHub). We currently got tests running from the `tests` folder when building the package.

But it seems we can remove the disabledTests. `test_current_version` doesn't seem to exist anymore and `test_error` seems to pass.

`tests/test_docs.py` seems to be skipped even with `export PATH=${docutils}/bin:$PATH`.
