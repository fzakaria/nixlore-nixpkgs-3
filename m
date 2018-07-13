From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wheel python package unpack failed using fetchPypi
Date: Fri, 13 Jul 2018 12:05:05 +0000
Message-ID: <43468.c404813799@nixpkgs.nixlore.dev>
In-Reply-To: <43468@nixpkgs.nixlore.dev>
References: <43468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43468#issuecomment-404813799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why could this happen: when I download numpy in my terminal via `pip downoad --only-binary=:all: numpy`, it fetches the wheel with those attributes, that I wrote in default.nix. But when I try to execute `nix-shell` it terminates with this error:
```
building '/nix/store/izcfrggm4za36lnlrcglwxm7v9mzg7cy-numpy-1.13.1-cp35-cp35m-manylinux1_x86_64.whl.drv'...

trying https://files.pythonhosted.org/packages/cp35/n/numpy/numpy-1.13.1-cp35-cp35m-manylinux1_x86_64.whl
 % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                Dload  Upload   Total   Spent    Left  Speed
 0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 16.1M  100 16.1M    0     0  6307k      0  0:00:02  0:00:02 --:--:-- 8999k
copying path '/nix/store/prswrxbr817yfczkclw8d9gagmwnfbc3-python3.5-coverage-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/19hsvj2l63f5slddz2z8sphj65mqdn42-python3.5-nose-1.3.7' from 'https://cache.nixos.org'...
building '/nix/store/xa8551mzxv7cp5k91awj8yms3f8hnv08-python3.5-numpy-1.13.1.drv'...
unpacking sources
patching sources
configuring
building
installing
/tmp/nix-build-python3.5-numpy-1.13.1.drv-0/dist /tmp/nix-build-python3.5-numpy-1.13.1.drv-0
numpy-1.13.1-cp35-cp35m-manylinux1_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/xa8551mzxv7cp5k91awj8yms3f8hnv08-python3.5-numpy-1.13.1.drv' failed with exit code 1
cannot build derivation '/nix/store/zm60ajzx74n3zlymcappggis2cqgkxzm-python3-3.5.5-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zm60ajzx74n3zlymcappggis2cqgkxzm-python3-3.5.5-env.drv' failed
```
