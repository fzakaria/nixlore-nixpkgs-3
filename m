From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Fri, 24 Apr 2020 16:25:48 +0000
Message-ID: <84512.c619113502@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-619113502
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the command to start a python shell and navigated to `result/lib/python37/site-packages` the problem seems related to `pendulum`.

A few questions arise:

1. Why isn't the original error passed back and we just get something saying it could not be found?
2. What do we need to add to the checkPhase to make sure the next time we have an error like this we get a build error? `python -c "import airflow"` ?
```
x@nixos /n/s/l/l/p/site-packages> bash /x/os/nixpkgs/here
Python 3.7.7 (default, Mar 10 2020, 06:34:06)
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import airflow
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/l8b7wpwwswfnx8fn86lk3biliqak8yqq-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/__init__.py", line 31, in <module>
    from airflow.utils.log.logging_mixin import LoggingMixin
  File "/nix/store/l8b7wpwwswfnx8fn86lk3biliqak8yqq-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/utils/__init__.py", line 24, in <module>
    from .decorators import apply_defaults as _apply_defaults
  File "/nix/store/l8b7wpwwswfnx8fn86lk3biliqak8yqq-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/utils/decorators.py", line 34, in <module>
    from airflow import settings
  File "/nix/store/l8b7wpwwswfnx8fn86lk3biliqak8yqq-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/settings.py", line 28, in <module>
    import pendulum
ModuleNotFoundError: No module named 'pendulum'
```
