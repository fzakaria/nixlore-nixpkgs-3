From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Thu, 23 Oct 2014 09:46:14 +0000
Message-ID: <66.c60215707@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-60215707
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the issue but don't know how to fix it. The two `virtualenvwrapper` shell scripts are wrapped to set the correct `PATH` and `PYTHONPATH`. The user has to source/evaluate the scripts (no "executing") and therefore `export PYTHONPATH=...` also affects the user shell.

I have tested different approaches like unset/restore the PYTHONPATH on the end of the script, but it doesn't work. Any  suggestions @iElectric ?

There is a environment variable called `VIRTUALENVWRAPPER_PYTHON` which points to a python version. I tried to set the PYTHONPATH (without exporting) but it doesn't work either:

```
export VIRTUALENVWRAPPER_PYTHON="PYTHONPATH=/nix/store/1mr0xanr3xfvvhr22mxlc928k3qp9qx4-python2.7-virtualenvwrapper-4.3/lib/python2.7/site-packages:/nix/store/2rv6ya6sdkbfmpsrclzpknyl7myfpkqy-python-2.7.8/lib/python2.7/site-packages:/nix/store/zq3278lli4z8p9gi11h7fl66anm1pxnw-python2.7-setuptools-5.8/lib/python2.7/site-packages:/nix/store/kl2rksvm2pfl71cf8rfwq51rm1hac22j-python2.7-distutils.cfg/lib/python2.7/site-packages:/nix/store/gs0prv43nh1nkis2rl6x4s61kxvwi5v9-python2.7-pbr-0.9.0/lib/python2.7/site-packages:/nix/store/b6lada5xfqm30sivl82zq8cz4jd293ji-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/0f80vwi0d3b1i0bk1klhzypb2m11m09c-python2.7-pip-1.5.6/lib/python2.7/site-packages:/nix/store/2j4jy0vj67h9wxirzmwm87a3b36nbcin-python2.7-stevedore-0.15/lib/python2.7/site-packages:/nix/store/czspn3xnsiz4pw44nhjl3dscmn88pa1p-python2.7-virtualenv-1.11.6/lib/python2.7/site-packages:/nix/store/bwyqjsq3fbff3m5kbykrl0zbzkxpxggg-python-readline-2.7.8/lib/python2.7/site-packages:/nix/store/hg0wbvgwjrcqhv5pif9xdga0piy340j3-python-sqlite3-2.7.8/lib/python2.7/site-packages:/nix/store/hjkq8g4kiyllamqbi7gp0qq31aqk2rn9-python-curses-2.7.8/lib/python2.7/site-packages:/nix/store/sz6sda2rw0f9axqvp5kf3n8343cjkv48-python2.7-virtualenv-clone-0.2.4/lib/python2.7/site-packages:/nix/store/1mr0xanr3xfvvhr22mxlc928k3qp9qx4-python2.7-virtualenvwrapper-4.3/lib/python2.7/site-packages  /nix/store/2rv6ya6sdkbfmpsrclzpknyl7myfpkqy-python-2.7.8/bin/python"
```

It works interactively in a shell but not for virtualenvwrapper:

```
bash: PYTHONPATH=/nix/store/1mr0xanr3xfvvhr22mxlc928k3qp9qx4-python2.7-virtualenvwrapper-4.3/lib/python2.7/site-packages:/nix/store/2rv6ya6sdkbfmpsrclzpknyl7myfpkqy-python-2.7.8/lib/python2.7/site-packages:/nix/store/zq3278lli4z8p9gi11h7fl66anm1pxnw-python2.7-setuptools-5.8/lib/python2.7/site-packages:/nix/store/kl2rksvm2pfl71cf8rfwq51rm1hac22j-python2.7-distutils.cfg/lib/python2.7/site-packages:/nix/store/gs0prv43nh1nkis2rl6x4s61kxvwi5v9-python2.7-pbr-0.9.0/lib/python2.7/site-packages:/nix/store/b6lada5xfqm30sivl82zq8cz4jd293ji-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/0f80vwi0d3b1i0bk1klhzypb 2m11m09c-python2.7-pip-1.5.6/lib/python2.7/site-packages:/nix/store/2j4jy0vj67h9wxirzmwm87a3b36nbcin-python2.7-stevedore-0.15/lib/python2.7/site-packages:/nix/store/czspn3xnsiz4pw44nhjl3dscmn88pa1p-python2.7-virtualenv-1.11.6/lib/python2.7/site-packages:/nix/store/bwyqjsq3fbff3m5kbykrl0zbzkxpxggg-python-readline-2.7.8/lib/python2.7/site-packages:/nix/store/hg0wbvgwjrcqhv5pif9xdga0piy340j3-python-sqlite3-2.7.8/lib/python2.7/site-packages:/nix/store/hjkq8g4kiyllamqbi7gp0qq31aqk2rn9-python-curses-2.7.8/lib/python2.7/site-packages:/nix/store/sz6sda2rw0f9axqvp5kf3n8343cjkv48-python2.7-virtualenv-clone-0.2.4/lib/python2.7/site-packages:/nix/store/1mr0xanr3xfvvhr22mxlc928k3qp9qx4-python2.7-virtualenvwrapper-4.3/lib/python2.7/site-packages /nix/store/2rv6ya6sdkbfmpsrclzpknyl7myfpkqy-python-2.7.8/bin/python: No such file or directory
```

We could include `virtualenvwrapper` in pythonFull (or use the `extraLibs` feature). Hmm... a bit dirty, right?
