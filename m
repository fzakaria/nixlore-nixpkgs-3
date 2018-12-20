From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Thu, 20 Dec 2018 13:37:46 +0000
Message-ID: <34066.c449001883@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-449001883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In virtualenv we see the same structure on non-nixos btw.

pypy:
```
ls -la venv/
drwxr-xr-x  6 root root  7 Dec 20 12:31 .
drwx------  4 root root  6 Dec 20 12:31 ..
drwxr-xr-x  2 root root 20 Dec 20 12:31 bin
lrwxrwxrwx  1 root root 18 Dec 20 12:31 include -> /usr/local/include
drwxr-xr-x  3 root root  5 Dec 20 12:31 lib_pypy
drwxr-xr-x  3 root root  3 Dec 20 12:31 lib-python
drwxr-xr-x 10 root root 11 Dec 20 12:31 site-packages
```
python3:
```
ls -la venv/lib/python3.7/site-packages/
total 83
drwxr-xr-x 13 root root  14 Dec 20 12:35 .
drwxr-xr-x  8 root root  60 Dec 20 12:35 ..
drwxr-xr-x  2 root root   3 Dec 20 12:35 __pycache__
drwxr-xr-x  2 root root   5 Dec 20 12:35 bin
-rw-r--r--  1 root root 126 Dec 20 12:35 easy_install.py
drwxr-xr-x  2 root root   3 Dec 20 12:35 include
drwxr-xr-x  3 root root   3 Dec 20 12:35 lib
drwxr-xr-x  5 root root   7 Dec 20 12:35 pip
drwxr-xr-x  2 root root   9 Dec 20 12:35 pip-18.1.dist-info
drwxr-xr-x  5 root root   7 Dec 20 12:35 pkg_resources
drwxr-xr-x  6 root root  43 Dec 20 12:35 setuptools
drwxr-xr-x  2 root root  11 Dec 20 12:35 setuptools-40.6.3.dist-info
drwxr-xr-x  4 root root  12 Dec 20 12:35 wheel
drwxr-xr-x  2 root root   9 Dec 20 12:35 wheel-0.32.3.dist-info
```
we need to take this into account in our python infrastructure.
