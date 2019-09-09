From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: propagate setuptools
Date: Mon, 09 Sep 2019 20:01:14 +0000
Message-ID: <68314.c529641775@nixpkgs.nixlore.dev>
In-Reply-To: <68314@nixpkgs.nixlore.dev>
References: <68314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68314#issuecomment-529641775
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that this broke `fwupd` (which breaks gnome3 tests).
It runs a script during build and we expected setuptools to be available
```
FAILED: libfwupd/fwupd.map
/build/fwupd-1.2.10/libfwupd/generate-version-script.py LIBFWUPD libfwupd/Fwupd-2.0.gir libfwupd/fwupd.map
Traceback (most recent call last):
  File "/build/fwupd-1.2.10/libfwupd/generate-version-script.py", line 11, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'
```
Adding `setuptools` would be proper, but I'm betting this assumption could be made often.
