From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fs: fix to make it work on Python3
Date: Wed, 17 Feb 2016 18:37:55 +0000
Message-ID: <13066.c185341303@nixpkgs.nixlore.dev>
In-Reply-To: <13066@nixpkgs.nixlore.dev>
References: <13066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13066#issuecomment-185341303
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `${python.interpreter} -m unittest discover -s $out/${python.sitePackages}/fs` I got another weird error. So instead of using unittest I tested with py.test. This test runner was able to find and run most of the tests, but still quite a lot failed. Quite some failed with:
`E       TypeError: a bytes-like object is required, not 'str'`
Then there were some resource specific issues which are to be expected. I think at this point it makes sense to keep the tests disabled for this package.
