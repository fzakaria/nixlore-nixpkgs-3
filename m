From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.setuptools: 36.7.1 -> 38.2.3
Date: Sat, 09 Dec 2017 08:38:28 +0000
Message-ID: <32244.c350433034@nixpkgs.nixlore.dev>
In-Reply-To: <32244@nixpkgs.nixlore.dev>
References: <32244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32244#issuecomment-350433034
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `checkPhase` we run `python setup.py test`. Packages can provide an option on how to deal with such situation. At some point `setuptools` introduced `python -m unittest` by default. This was however only working with Python 3. Now, it seems it also functions with Python 2 packages. I don't see it anywhere mentioned in the changelog, but it is a good change.

Therefore, the cause of failing packages is that now they have to have their test dependencies defined or `doCheck` put to false, or else they will fail to build.
