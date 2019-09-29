From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.zetup: 0.2.52 -> 0.2.63
Date: Sun, 29 Sep 2019 11:37:09 +0000
Message-ID: <69897.c536288536@nixpkgs.nixlore.dev>
In-Reply-To: <69897@nixpkgs.nixlore.dev>
References: <69897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69897#issuecomment-536288536
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `robotframework-tools`:
```
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 88, in <module>
      setup_requires=SETUP_REQUIRES + (zfg.SETUP_REQUIRES or []),
  TypeError: can only concatenate list (not "Requirements") to list
```
both macos 10.13 & non-nixos linux x86_64, py27 & py37.
