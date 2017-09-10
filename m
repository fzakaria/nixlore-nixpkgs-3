From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager tests fail with "dictionary size changed during iteration"
Date: Sun, 10 Sep 2017 19:58:02 +0000
Message-ID: <29169.c328367595@nixpkgs.nixlore.dev>
In-Reply-To: <29169@nixpkgs.nixlore.dev>
References: <29169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29169#issuecomment-328367595
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our default `checkPhase` runs `python setup.py test`, which asks `setuptools` to find and execute tests. `setuptools` then uses `easy_install` to download and install test dependencies. This can be configured with `distutils.cfg`. Therefore, this is likely a bug somewhere in `setuptools` or `distutils`. An easy solution would likely be to manually specify the `checkPhase`.
