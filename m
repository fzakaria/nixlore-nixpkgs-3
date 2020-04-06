From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Mon, 06 Apr 2020 21:04:01 +0000
Message-ID: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
$ airflow webserver                                                                                             
[2020-04-06 16:51:16,603] {__init__.py:51} INFO - Using executor SequentialExecutor
  ____________       _____________
 ____    |__( )_________  __/__  /________      __
____  /| |_  /__  ___/_  /_ __  /_  __ \_ | /| / /
___  ___ |  / _  /   _  __/ _  / / /_/ /_ |/ |/ /
 _/_/  |_/_/  /_/    /_/    /_/  \____/____/|__/
[2020-04-06 16:51:17,141] {dagbag.py:90} INFO - Filling up the DagBag from /tmp/airflow/dags
Running the Gunicorn Server with:
Workers: 4 sync
Host: 0.0.0.0:8080
Timeout: 120
Logfiles: - -
=================================================================

Error: No module named 'airflow'
[2020-04-06 16:53:17,370] {cli.py:832} ERROR - No response from gunicorn master within 120 seconds
[2020-04-06 16:53:17,370] {cli.py:833} ERROR - Shutting down webserver
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p python3.withPackages (p: [p.apache-airflow])`
2. `AIRFLOW_HOME=/tmp/airflow airflow initdb`
3. `AIRFLOW_HOME=/tmp/airflow airflow webserver`

**Expected behavior**

A functioning airflow webserver


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                  ~
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.03beta1064.4dc8447c55f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(grfn): `"home-manager, nixpkgs-unstable-20.09pre218717.05f0934825c"`
 - channels(root): `"nixos-20.03beta1064.4dc8447c55f, nixos-hardware, nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
attribute:
  - python3Packages.apache-airflow
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84512
