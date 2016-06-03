From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.word2vec: init at 0.9.1
Date: Fri, 03 Jun 2016 14:01:29 +0000
Message-ID: <15937.c223586661@nixpkgs.nixlore.dev>
In-Reply-To: <15937@nixpkgs.nixlore.dev>
References: <15937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15937#issuecomment-223586661
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you have specified all dependencies? According to setup.py you need indeed only `cython` and `numpy` to install the package, and both you've added. But according to Travis tests are not run.
You might want to add a checkPhase with

```
${python.interpreter} -m unittest discover`
```

This should likely find the tests.
