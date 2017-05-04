From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyLD: init at 0.7.2
Date: Thu, 04 May 2017 05:51:05 +0000
Message-ID: <25486.c299101663@nixpkgs.nixlore.dev>
In-Reply-To: <25486@nixpkgs.nixlore.dev>
References: <25486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25486#issuecomment-299101663
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I see that you tested without sandboxing so that way I know that we should definitely test the expression as dependencies might be missing.

When building it, it shows 
```
Ran 0 tests in 0.000s
```
This is not good. We like to have tests, and if no tests are found then it either means the test runner is looking in the wrong place, or there simply are no tests. In the former case we fix the `checkPhase` to make it find the tests, and in the latter case we explicitly disable the `checkPhase` and leave a comment stating why the `checkPhase` is disabled.
