From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.progressbar2: init at 3.12.0
Date: Wed, 17 Jan 2018 00:17:50 +0000
Message-ID: <33920.r89290766@nixpkgs.nixlore.dev>
In-Reply-To: <33920@nixpkgs.nixlore.dev>
References: <33920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33920#pullrequestreview-89290766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why did you disable tests?

`setup.py` seems to download missing requirements:
```
Download error on https://pypi.python.org/simple/pytest-runner/: [Errno -2] Name or service not known -- Some packages may not be found!
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
```
But no luck even if we use `pytestrunner` from nixpkgs, since `pytest-runner>=2.8` is required. We will need to update it beforhand.

Maybe you didn't see the download errors if you don't have enabled sandboxing.
