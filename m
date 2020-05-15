From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Fri, 15 May 2020 08:44:01 +0000
Message-ID: <66366.c629112196@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-629112196
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_PYTHONPREFIX` seems to be the culprit:

```sh
$ readlink -f $(which virtualenv)
/nix/store/hdy9m0sfn8fcww97lhfrkirj1ba947zm-python3-3.7.7-env/bin/virtualenv

$ cat $(which virtualenv)
#! /nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash -e
export NIX_PYTHONPREFIX='/nix/store/hdy9m0sfn8fcww97lhfrkirj1ba947zm-python3-3.7.7-env'
export NIX_PYTHONEXECUTABLE='/nix/store/hdy9m0sfn8fcww97lhfrkirj1ba947zm-python3-3.7.7-env/bin/python3.7'
export NIX_PYTHONPATH='/nix/store/hdy9m0sfn8fcww97lhfrkirj1ba947zm-python3-3.7.7-env/lib/python3.7/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/aldxb9bzrdc8dsvab5snxpw76w0w18l4-python3.7-virtualenv-16.7.9/bin/virtualenv"  "$@"
```

`/nix/store/aldxb9bzrdc8dsvab5snxpw76w0w18l4-python3.7-virtualenv-16.7.9/bin/virtualenv` without these `NIX_whatever` env vars works just fine 😑.
