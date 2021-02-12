From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pip in virtual env when using venv module from python3.withPackages
Date: Fri, 12 Feb 2021 17:50:06 +0000
Message-ID: <79702.c778344450@nixpkgs.nixlore.dev>
In-Reply-To: <79702@nixpkgs.nixlore.dev>
References: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-778344450
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pinging me stalebot! I have verified again and this issue is not present with the current stable release. Yay! :tada: 

This can by using the code below and executing the same steps described in the issue.

``` nix
with import (
  builtins.fetchTarball {
    name = "nixos-unstable-2020-02-10";
    url = "https://releases.nixos.org/nixos/20.09/nixos-20.09.3087.2394284537b/nixexprs.tar.xz";
    sha256 = "0bnwjsamw5hmmv8j6yh9r11qap7gvy4hi0knd6vi7hm0y60wnrar";
  }) {};

  (pkgs.python3.withPackages (ps: with ps;
  [
    pip
    wheel
    setuptools
  ])).env
```


```
[nix-shell:~/code/3rd-party/delme]$ type python
python is /nix/store/fgmf6x7r91g0mxyfv7pmdni0k03izn75-python3-3.8.5-env/bin/python

[nix-shell:~/code/3rd-party/delme]$ type pip
pip is /nix/store/fgmf6x7r91g0mxyfv7pmdni0k03izn75-python3-3.8.5-env/bin/pip

[nix-shell:~/code/3rd-party/delme]$ python -m venv venv

[nix-shell:~/code/3rd-party/delme]$ ./venv/bin/pip --version
pip 20.1.1 from /home/user/code/3rd-party/delme/venv/lib/python3.8/site-packages/pip (python 3.8)

```
