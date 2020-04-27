From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Mon, 27 Apr 2020 10:43:54 +0000
Message-ID: <84512.c619897629@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-619897629
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional info:
In case the PATH entry for gunicorn is removed before calling into the wrapper script, the script could be started up without any problems.

The difference between gunicorn executables:
1. Original PATH entry (`PATH=...:/nix/store/brnpyppmmmzi0pkz6s42kmkgldxwzq14-python3.7-gunicorn-20.0.4/bin:...`), the gunicorn found is:
```
/nix/store/brnpyppmmmzi0pkz6s42kmkgldxwzq14-python3.7-gunicorn-20.0.4/bin/gunicorn
```
This script only sets PATH (no NIX_PYTHONPATH, etc), then executes the wrapper script. The python module airflow is not found.

2. Removing gunicorn package from path, the gunicorn found is:
```
/nix/store/mq5bpyxjxfadq3xs2wzpcax1i6kzcyfw-python3-3.7.7-env/bin/gunicorn
```
This sets the NIX_PYTHONPATH, NIX_PYTHONPREFIX and NIX_PYTHONEXECUTABLE before calling into the above script in gunicorn package. 

How e.g NIX_PYTHONPATH is propagated to subprocesses, if any?
