From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Wed, 19 Dec 2018 14:33:08 +0000
Message-ID: <52524.c448616270@nixpkgs.nixlore.dev>
In-Reply-To: <52524@nixpkgs.nixlore.dev>
References: <52524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52524#issuecomment-448616270
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried running compilation of all dependent packages but got a python error
```
# nix-shell -p nox --run "nox-review wip"
Traceback (most recent call last):
  File "/nix/store/q44d9mm88q6b5xlxdf49maxapm00f82a-nox-0.0.6/bin/.nox-review-wrapped", line 12, in <module>
    sys.exit(cli())
  File "/nix/store/sbgdkzwznx5vx2w8iz1rxbxi6c3ibka6-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 722, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/sbgdkzwznx5vx2w8iz1rxbxi6c3ibka6-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 676, in main
    _verify_python3_env()
  File "/nix/store/sbgdkzwznx5vx2w8iz1rxbxi6c3ibka6-python3.6-click-6.7/lib/python3.6/site-packages/click/_unicodefun.py", line 118, in _verify_python3_env
    'for mitigation steps.' + extra)
RuntimeError: Click will abort further execution because Python 3 was configured to use ASCII as encoding for the environment.  Consult http://click.pocoo.org/python3/for mitigation steps.

Additional information: on this system no suitable UTF-8
locales were discovered.  This most likely requires resolving
by reconfiguring the locale system.
```
