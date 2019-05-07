From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv fails to create virtualenv outside of `nix-shell`
Date: Tue, 07 May 2019 14:03:42 +0000
Message-ID: <48107.c490093567@nixpkgs.nixlore.dev>
In-Reply-To: <48107@nixpkgs.nixlore.dev>
References: <48107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48107#issuecomment-490093567
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(tested on NixOS 19.03)
I tried steps to reproduce from [the issue descripton](https://github.com/NixOS/nixpkgs/issues/48107#issue-368194457) on NixOS 19.03

> 1. `nix-env -i pipenv`
> 2. `cd $(mktemp -d)`
> 3. `pipenv install`

output of `nix-env -i pipenv` (click to expand)
```
installing 'pipenv-2018.11.26'
these paths will be fetched (8.82 MiB download, 30.52 MiB unpacked):
  /nix/store/1ivbmg3kg1pnp81jr8c76p4r1mdcgg62-python3.7-virtualenv-16.4.1
  /nix/store/30whm1n7baz436a2850bqz4gix0m5612-python3.7-mccabe-0.6.1
  /nix/store/67svzmip2y006da5hxk0alw3lzksjmiw-python-recursive-pth-loader-1.0
  /nix/store/6paazxg5gqjv2q1jskbq6s6n67xm9fvr-python3.7-invoke-1.2.0
  /nix/store/86b79h895inhj9h6z3qzyq6pja4yjbrz-python3.7-pip-19.0.3
  /nix/store/8jcync4248iq73ny01cw8j7w5m94y37y-python3.7-entrypoints-0.3
  /nix/store/9la2vqlkfylxgk807bw4pgajzzzsa2sf-python3.7-pyflakes-2.1.0
  /nix/store/c9lwp70y0kc4099d8as403pdn5hdsjnn-python3.7-virtualenv-clone-0.5.1
  /nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26
  /nix/store/j36596qp47qnasx17nlrrd1f43c1ngnq-python3.7-Arpeggio-1.9.0
  /nix/store/kh5mjxssksavsz6l3jj8dd3jd3ssvvwc-python3.7-parver-0.2.1
  /nix/store/m4afsmk95qd54xi464pzlhw1bl1911xa-python3.7-attrs-18.2.0
  /nix/store/msg8v0f7kp9hpx6i57cfrcp98bihk7fm-python3.7-flake8-3.7.6
  /nix/store/w0r3pnqa88yypkp0jyg8abi1vvzv0s5b-pew-1.1.2
  /nix/store/wnl1qp6f9rmic2pnpx7q9g581drb8768-python3.7-pycodestyle-2.5.0
copying path '/nix/store/67svzmip2y006da5hxk0alw3lzksjmiw-python-recursive-pth-loader-1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j36596qp47qnasx17nlrrd1f43c1ngnq-python3.7-Arpeggio-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m4afsmk95qd54xi464pzlhw1bl1911xa-python3.7-attrs-18.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8jcync4248iq73ny01cw8j7w5m94y37y-python3.7-entrypoints-0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6paazxg5gqjv2q1jskbq6s6n67xm9fvr-python3.7-invoke-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/30whm1n7baz436a2850bqz4gix0m5612-python3.7-mccabe-0.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/86b79h895inhj9h6z3qzyq6pja4yjbrz-python3.7-pip-19.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/wnl1qp6f9rmic2pnpx7q9g581drb8768-python3.7-pycodestyle-2.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9la2vqlkfylxgk807bw4pgajzzzsa2sf-python3.7-pyflakes-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1ivbmg3kg1pnp81jr8c76p4r1mdcgg62-python3.7-virtualenv-16.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/msg8v0f7kp9hpx6i57cfrcp98bihk7fm-python3.7-flake8-3.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/kh5mjxssksavsz6l3jj8dd3jd3ssvvwc-python3.7-parver-0.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c9lwp70y0kc4099d8as403pdn5hdsjnn-python3.7-virtualenv-clone-0.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w0r3pnqa88yypkp0jyg8abi1vvzv0s5b-pew-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26' from 'https://cache.nixos.org'...
building '/nix/store/cr92r8a14rrj8b1nbhwgf87dv3kyx0ji-user-environment.drv'...
created 2 symlinks in user environment
```
output of `pipenv install` in fresh temporary dir:
```
Creating a virtualenv for this project…
Pipfile: /tmp/tmp.0l7MmpS7uM/Pipfile
Using /nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/bin/python3.7 (3.7.3) to create virtualenv…
⠋ Creating virtual environment...
✘ Failed creating virtual environment 
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/cli/command.py", line 254, in install
[pipenv.exceptions.VirtualenvCreationException]:       editable_packages=state.installstate.editables,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 1741, in do_install
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 574, in ensure_project
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 506, in ensure_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       python=python, site_packages=site_packages, pypi_mirror=pypi_mirror
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/h3249czbivbqjan2z3qp0jqj1xpx4fmq-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 935, in do_create_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       extra=[crayons.blue("{0}".format(c.err)),]
[pipenv.exceptions.VirtualenvCreationException]: /nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/bin/python3.7: No module named virtualenv

Failed to create virtual environment.
```
So that's a different error message, but still not working as expected.

Like the original error, this one also occurs with `pipenv` is uninstalled again and the steps to reproduce are repeated with `nix run nixpkgs.pipenv` instead of `nix-env -i pipenv`, but not with `nix-shell -p pipenv` instead of  `nix-env -i pipenv`. (With `nix-shell -p pipenv` it seems to work as expected.)

---

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.12, NixOS, 19.03.172470.a177da6b86e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172494.2dcbd447e42"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Edit: Ah, the change from 11d491d didn't make it into the 19.03 release, yet, so I guess it is kinda expected that it won't work there, yet. I might try with the `nixos-unstable` channel later on.
