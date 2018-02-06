From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 12:05:07 +0000
Message-ID: <34642.c363402659@nixpkgs.nixlore.dev>
In-Reply-To: <34642@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#issuecomment-363402659
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Do ajpy and mysqlclient provide tests? If so, you should specify the appropriate `checkPhase`. Otherwise, please set `doCheck = false` and add a comment that there are no tests.

Regarding ipy, the tests don't seem to run there as well. Do you have an idea why?
Maybe use `nosetests` in the `checkPhase`? See https://github.com/autocracy/python-ipy/blob/master/.travis.yml
Another idea would be to use `make -B`.
