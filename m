From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hypothesis 3.1
Date: Sun, 13 Mar 2016 14:46:12 +0000
Message-ID: <13876.c195967168@nixpkgs.nixlore.dev>
In-Reply-To: <13876@nixpkgs.nixlore.dev>
References: <13876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13876#issuecomment-195967168
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou The tests don't fail because the tests are not included in the archive :)

In the last setuptools update there has been a change in how setuptools behaves when calling `python setup.py test`. Often upstream wants us to test explicitly with either `py.test` or `nosetests` instead of using `python setup.py test`. We do this by overriding the checkPhase. This is often forgotten though by contributors. When `setup.py` doesn't mention a test suite runner, then since this setuptools update, it will always run unittest. Before, it would just silently pass (!!).

This is great, because it helps us find cases where we invoke the test runner incorrectly. However, sometimes tests still silently pass with `python setup.py test`. But there have also been cases where errors occurred...

I think it is good to be explicit about the test runner and whether tests work. When it says, `doCheck = False;`, then you know the package is not tested. When it is not `False`, then it might mean it passes tests but it could also mean there simply weren't any tests to check whether is actually builds. You simply wouldn't know because of the before mentioned 'bugs'
