From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not have flake8 and ipython in the same python env
Date: Sat, 01 Apr 2017 08:03:39 +0000
Message-ID: <24517.c290904303@nixpkgs.nixlore.dev>
In-Reply-To: <24517@nixpkgs.nixlore.dev>
References: <24517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24517#issuecomment-290904303
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct. The solution here is to use `python.buildEnv` and pass `ignoreCollisions`. Check the Nixpkgs manual for details. The reason this collision occurs on Python 2 is because the packages here are namespace packages. `withPackages` by default does not ignore collisions although we might want to change that behavior.
