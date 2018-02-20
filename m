From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Tue, 20 Feb 2018 23:14:30 +0000
Message-ID: <35252.r98026302@nixpkgs.nixlore.dev>
In-Reply-To: <35252@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#pullrequestreview-98026302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fine so far.
However, looking at https://travis-ci.org/papis/papis/jobs/344071736, I see that we're only running 11/35 tests.
Maybe you could specify
```
checkPhase = ''
  make test
  make test-non-pythonic
'';
```
But then, we'd need to package https://pypi.org/project/dmenu/ and at least add `pytest` to `checkInputs`: https://github.com/papis/papis/blob/master/setup.py#L87
