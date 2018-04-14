From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python.pkgs: pip 9.0.3 -> 10.0.1
Date: Sat, 14 Apr 2018 17:15:39 +0000
Message-ID: <38939.c381344597@nixpkgs.nixlore.dev>
In-Reply-To: <38939@nixpkgs.nixlore.dev>
References: <38939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38939#issuecomment-381344597
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `docker-py` which in effect breaks moto -> pandas (moto is test dependency) -> other stuff.

https://nix-cache.s3.amazonaws.com/log/kaw1dwx9x5qzp7xad2d8576ad8ksnxis-python2.7-docker-3.2.1.drv

- [x] https://github.com/docker/docker-py/issues/1993 (is fixed with 3.3.0)
- [x] https://github.com/xZise/flake8-future-import/issues/17 (is fixed with 0.4.5)
- [x] https://github.com/jazzband/pip-tools/issues/648 (should be fixed with upcoming 2.0.0)
- [ ] https://github.com/tweepy/tweepy/issues/1029
