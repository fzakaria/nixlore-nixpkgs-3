From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Wed, 11 Apr 2018 14:31:51 +0000
Message-ID: <38738.c380473702@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-380473702
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on NixOS (with sandboxing):
```
nix run nixpkgs.nox -c nox-review pr 38738
[...]
running install tests
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.5.0, py-1.5.3, pluggy-0.6.0
rootdir: /build/pytest-flake8-1.0.0, inifile: tox.ini
plugins: flake8-1.0.0
collected 15 items

Processing ./praw-5.2.0-py2.py3-none-any.whl
Requirement already satisfied: update-checker>=0.16 in /nix/store/l7bw2l1zhm81x1bs3djgcixsq9rl4wiq-python3.6-update_checker-0.16/lib/python3.6/site-packages (from praw==5.2.0)
Collecting prawcore<0.13,>=0.12.0 (from praw==5.2.0)
  Could not find a version that satisfies the requirement prawcore<0.13,>=0.12.0 (from praw==5.2.0) (from versions: )
No matching distribution found for prawcore<0.13,>=0.12.0 (from praw==5.2.0)
builder for '/nix/store/bjj9ay3hiv0qmmcr2yi7ij40pjvzpqdg-python3.6-praw-5.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/vnkaf1chhcc814jjfa5was8br7rd7scw-i3pystatus-2018-04-11-unstable.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vnkaf1chhcc814jjfa5was8br7rd7scw-i3pystatus-2018-04-11-unstable.drv' failed
The invocation of "nix-build -A i3pystatus /home/davidak/.nox/nixpkgs" failed
```
