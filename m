From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Mon, 22 May 2017 10:13:44 +0000
Message-ID: <25985.c303058751@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303058751
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the usecase? I'm afraid if this would lead to #17749.

In the PR you referred to you initially proposed using `set PYTHONPATH`. I was against that since that would remove the possibility to use `PYTHONPATH` as a user, it would have broken importing modules with `ipython` and `nix-shell`, and it would have broken the `checkPhase`. If we, instead, use `NIX_PYTHONPATH` in Nixpkgs, then users can still use `PYTHONPATH`.

> How about extending it to NIX_PYTHON${MAJOR}${MINOR}PATH?

I've thought of that before, but I don't think it is much of an improvement. It works, as long as we assume that all `site-packages` of a certain Python interpreter version should also be used together. This may not be the case. Consider e.g. if we were still using `--prefix PYTHONPATH`. In this case that could be `NIX_PYTHONPATH35PATH`. Now, we have a Python 3.5 application calling another Python 3.5 application, but both use different versions of the same library. Having versioned `PYTHONPATH` wouldn't solve this issue. 

Instead, I would like to add `providesPythonModules = pythonDerivation;` Nix attribute to derivations that provide Python modules for that specific Python derivation. We could then use Nix to create a `PYTHONPATH` instead of our current `setupHook` (although we likely would still have to add `$out` ourselves.
