From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.8 -> 0.1.9
Date: Sun, 04 Mar 2018 13:07:01 +0000
Message-ID: <36286.c370228120@nixpkgs.nixlore.dev>
In-Reply-To: <36286@nixpkgs.nixlore.dev>
References: <36286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36286#issuecomment-370228120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.035s

Please run the tests by setting something like
```
checkPhase = ''
  nosetests
'';
```

However, I think we'll have to go back to using `fetchFromGitHub` because the `tests` folder seems to be missing from the PyPI tarball.
