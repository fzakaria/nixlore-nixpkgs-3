From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-redis-lock: init at 3.3.1
Date: Wed, 05 Jun 2019 21:48:34 +0000
Message-ID: <62668.c499268218@nixpkgs.nixlore.dev>
In-Reply-To: <62668@nixpkgs.nixlore.dev>
References: <62668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62668#issuecomment-499268218
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that though you've set `doCheck = true;`, it's not actually picking up any tests.

You may have to set the `checkPhase` to something like `pytest tests/` by the looks of it, of course adding `pytest` as a `checkInput`.

One trick you can use to decode how a project wants their tests to be run is following their `.travis.yml`.
