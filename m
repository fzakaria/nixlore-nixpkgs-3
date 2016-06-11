From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior : 1.0.2 -> 1.4.0
Date: Sat, 11 Jun 2016 16:57:54 +0000
Message-ID: <16127.c225374659@nixpkgs.nixlore.dev>
In-Reply-To: <16127@nixpkgs.nixlore.dev>
References: <16127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16127#issuecomment-225374659
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default tests are invoked with `${python.interpreter} -m unittest discover`. `unittest` isn't really flexible with partially disabling tests so in that case the easiest method would be to use `sed` or `substituteInPlace` to patch the names of the tests.

I would prefer you (or someone) would add the dependencies instead of disabling the tests, because now we won't know whether it builds or not. Luckily no other packages depend on this package so it won't affect others at least.
