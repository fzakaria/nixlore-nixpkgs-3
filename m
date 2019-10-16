From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] bepasty: add setuptools
Date: Wed, 16 Oct 2019 14:11:38 +0000
Message-ID: <71218.c542720982@nixpkgs.nixlore.dev>
In-Reply-To: <71218@nixpkgs.nixlore.dev>
References: <71218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71218#issuecomment-542720982
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I enable the service I get this error during startup
```
Oct 16 14:03:19 prism systemd[1]: Started Bepasty Server paste.krebsco.de.
Oct 16 14:03:19 prism gunicorn[1317]: Traceback (most recent call last):
Oct 16 14:03:19 prism gunicorn[1317]:   File "/nix/store/yqfr2j1ajcknvmxsbnvk93mas2764832-python2.7-gunicorn-19.9.0/bin/.gunicorn-wrapped", line 7, in <module>
Oct 16 14:03:19 prism gunicorn[1317]:     from gunicorn.app.wsgiapp import run
Oct 16 14:03:19 prism gunicorn[1317]:   File "/nix/store/yqfr2j1ajcknvmxsbnvk93mas2764832-python2.7-gunicorn-19.9.0/lib/python2.7/site-packages/gunicorn/app/wsgiapp.py", line 9, in <modul>
Oct 16 14:03:19 prism gunicorn[1317]:     from gunicorn.app.base import Application
Oct 16 14:03:19 prism gunicorn[1317]:   File "/nix/store/yqfr2j1ajcknvmxsbnvk93mas2764832-python2.7-gunicorn-19.9.0/lib/python2.7/site-packages/gunicorn/app/base.py", line 12, in <module>
Oct 16 14:03:19 prism gunicorn[1317]:     from gunicorn import util
Oct 16 14:03:19 prism gunicorn[1317]:   File "/nix/store/yqfr2j1ajcknvmxsbnvk93mas2764832-python2.7-gunicorn-19.9.0/lib/python2.7/site-packages/gunicorn/util.py", line 12, in <module>
Oct 16 14:03:19 prism gunicorn[1317]:     import pkg_resources
Oct 16 14:03:19 prism gunicorn[1317]: ImportError: No module named pkg_resources
Oct 16 14:03:19 prism systemd[1]: bepasty-server-paste.krebsco.de.service: Main process exited, code=exited, status=1/FAILURE
```
also putting it in buildInputs yields the same result

also happening with python3
```
Oct 16 14:29:13 prism systemd[1]: Started Bepasty Server paste.krebsco.de.
Oct 16 14:29:13 prism gunicorn[27850]: Traceback (most recent call last):
Oct 16 14:29:13 prism gunicorn[27850]:   File "/nix/store/zg8xn39hkinhb4k7xqn4k9rix6s9rapn-python3.7-gunicorn-19.9.0/bin/.gunicorn-wrapped", line 7, in <module>
Oct 16 14:29:13 prism gunicorn[27850]:     from gunicorn.app.wsgiapp import run
Oct 16 14:29:13 prism gunicorn[27850]:   File "/nix/store/zg8xn39hkinhb4k7xqn4k9rix6s9rapn-python3.7-gunicorn-19.9.0/lib/python3.7/site-packages/gunicorn/app/wsgiapp.py", line 9, in <module>
Oct 16 14:29:13 prism gunicorn[27850]:     from gunicorn.app.base import Application
Oct 16 14:29:13 prism gunicorn[27850]:   File "/nix/store/zg8xn39hkinhb4k7xqn4k9rix6s9rapn-python3.7-gunicorn-19.9.0/lib/python3.7/site-packages/gunicorn/app/base.py", line 12, in <module>
Oct 16 14:29:13 prism gunicorn[27850]:     from gunicorn import util
Oct 16 14:29:13 prism gunicorn[27850]:   File "/nix/store/zg8xn39hkinhb4k7xqn4k9rix6s9rapn-python3.7-gunicorn-19.9.0/lib/python3.7/site-packages/gunicorn/util.py", line 12, in <module>
Oct 16 14:29:13 prism gunicorn[27850]:     import pkg_resources
Oct 16 14:29:13 prism gunicorn[27850]: ModuleNotFoundError: No module named 'pkg_resources'
Oct 16 14:29:13 prism systemd[1]: bepasty-server-paste.krebsco.de.service: Main process exited, code=exited, status=1/FAILURE
```
