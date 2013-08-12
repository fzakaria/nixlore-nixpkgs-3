From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 21:02:12 +0000
Message-ID: <815.c22525111@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22525111
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: Thanks for the explanation.

I tried to run pypi2nix and got this message:
```
$ git checkout origin/pr/815
$ nix-build -A python27Packages.pypi2nix
$ ./result/bin/pypi2nix
Traceback (most recent call last):
  File "/nix/store/27gwi3xgy3m6ksnr89ks5p93dciyqvi0-python2.7-pypi2nix-1.0_f0bed8037538de481fab19af0521cb771c148aff/bin/.pypi2nix-wrapped", line 9, in <module>
    load_entry_point('pypi2nix==0.0.1', 'console_scripts', 'pypi2nix')()
  File "/nix/store/27gwi3xgy3m6ksnr89ks5p93dciyqvi0-python2.7-pypi2nix-1.0_f0bed8037538de481fab19af0521cb771c148aff/lib/python2.7/site-packages/pypi2nix-0.0.1-py2.7.egg/pypi2nix/cli.py", line 80, in main
    f.close()
UnboundLocalError: local variable 'f' referenced before assignment
```
Reading the code, I see that it expects a json file as sys.argv[1]. But it'd be nice to just have a "Usage: pypi2nix ...." message instead of this traceback :-)

Also, if I pass it a non-existing path it prints the same traceback. Could you improve the error handling?

Lastly, you have an "eggsdir = '/home/rok/.buildout/eggs'" line in pypi2nix/cli.py and this eggsdir variable is used further down in the code.
