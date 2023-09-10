From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Sun, 10 Sep 2023 17:07:06 +0000
Message-ID: <88711.c1712877197@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-1712877197
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p 'python3.withPackages (ps: [ps.requests])' --run 'which python && python3 -m venv /tmp/ve && cat /tmp/ve/pyvenv.cfg && /tmp/ve/bin/python -c "import requests"'
/nix/store/nj48w2rm3w7z69qy97lbm65xv7nycmdz-python3-3.10.12-env/bin/python
home = /nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/bin
include-system-site-packages = false
version = 3.10.12
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'requests'
```
