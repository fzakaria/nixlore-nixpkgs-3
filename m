From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Thu, 16 Jan 2020 07:19:35 +0000
Message-ID: <66366.c575018090@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-575018090
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `venv` standard library module also works with `python3` but not with `python3.withPackages`.

```console
$ nix-shell --pure -p 'python3.withPackages (ps: [])'  

[nix-shell:/tmp]$ python -m venv testenv
Error: Command '['/tmp/testenv/bin/python3.7', '-Im', 'ensurepip', '--upgrade', '--default-pip']' returned non-zero exit status 1.

[nix-shell:/tmp]$ /tmp/testenv/bin/python3.7 -Im ensurepip --upgrade --default-pip
Looking in links: /run/user/1000/tmpdx_j6cmh
Collecting setuptools
Collecting pip
Installing collected packages: setuptools, pip
ERROR: Could not install packages due to an EnvironmentError: [Errno 30] Read-only file system: '/nix/store/bzvpdbzdy3a1qba8f9ynrzyz811c10pp-python3-3.7.6/lib/python3.7/site-packages/easy_install.py'
```
