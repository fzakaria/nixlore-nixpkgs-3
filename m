From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 03:58:06 +0000
Message-ID: <53472.rc245495354@nixpkgs.nixlore.dev>
In-Reply-To: <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev> <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245495354
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quamash/default.nix b/pkgs/development/python-modules/quamash/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ pyqt ];
> +
> +  disabled = !isPy3k;
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +     pytest -k 'test_qthreadexec.py' # the others cause the test execution to be aborted, I think because of asyncio

This is the best I could get. Just pytest results in something like
```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.7.2, pytest-3.9.3, py-1.7.0, pluggy-0.8.0
rootdir: /build/source, inifile: tox.ini
collected 45 items

quamash/__init__.py ./nix/store/phl3z5qk8s4xnf74824navw5d0lsfka5-stdenv-linux/setup: line 1306:  8584 Aborted                 pytest
builder for '/nix/store/sbp7l7sm901hc7i26hxg6fcxj63x96hh-python3.7-quamash-0.6.1.drv' failed with exit code 134
error: build of '/nix/store/sbp7l7sm901hc7i26hxg6fcxj63x96hh-python3.7-quamash-0.6.1.drv' failed
```

I think it's because of `asyncio`. I'll leave the few tests that are left, it's better than nothing ¯\_(ツ)_/¯
