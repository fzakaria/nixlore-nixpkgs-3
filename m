From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Sun, 10 Sep 2023 17:03:38 +0000
Message-ID: <88711.c1712876345@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-1712876345
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python.buildEnv` works, but it installs the wrong interpreter:

```
nix-shell -p 'python3.buildEnv.override { }' --run 'which python && python3 -m venv /tmp/ve && cat /tmp/ve/pyvenv.cfg'
/nix/store/z15j31jsxnpsr33fxrx46xmczphaahdr-python3-3.10.12-env/bin/python
home = /nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/bin
include-system-site-packages = false
version = 3.10.12
```
