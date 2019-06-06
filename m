From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tifffile
Date: Thu, 06 Jun 2019 06:47:31 +0000
Message-ID: <62755.r246383987@nixpkgs.nixlore.dev>
In-Reply-To: <62755@nixpkgs.nixlore.dev>
References: <62755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62755#pullrequestreview-246383987
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ nix-build -A python2Packages.imagecodecs-lite
these derivations will be built:
  /nix/store/99yx9b4m7m4h6ahbgsgwvvsh5vz5imw1-python2.7-imagecodecs-lite-2019.4.20.drv
building '/nix/store/99yx9b4m7m4h6ahbgsgwvvsh5vz5imw1-python2.7-imagecodecs-lite-2019.4.20.drv'...
unpacking sources
unpacking source archive /nix/store/4jmyxkmhpaliifbhh4qq42dkqgm13d70-imagecodecs-lite-2019.4.20.tar.gz
source root is imagecodecs-lite-2019.4.20
setting SOURCE_DATE_EPOCH to timestamp 1555874253 of file imagecodecs-lite-2019.4.20/setup.cfg
patching sources
configuring
building
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 24, in <module>
    code, re.MULTILINE | re.DOTALL).groups()[0]
AttributeError: 'NoneType' object has no attribute 'groups'
builder for '/nix/store/99yx9b4m7m4h6ahbgsgwvvsh5vz5imw1-python2.7-imagecodecs-lite-2019.4.20.drv' failed with exit code 1
error: build of '/nix/store/99yx9b4m7m4h6ahbgsgwvvsh5vz5imw1-python2.7-imagecodecs-lite-2019.4.20.drv' failed
```
The `imagecodecs-lite` library fails to be built with Python 2 (Python 3 works fine). Therefore, one should add `disabled = !isPy3k;`.
