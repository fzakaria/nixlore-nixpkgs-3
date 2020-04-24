From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Fri, 24 Apr 2020 15:51:05 +0000
Message-ID: <84512.c619094102@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-619094102
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate:
```
~/o/nixpkgs> ./result/bin/airflow webserver
[2020-04-24 10:50:09,433] {__init__.py:51} INFO - Using executor SequentialExecutor
  ____________       _____________
 ____    |__( )_________  __/__  /________      __
____  /| |_  /__  ___/_  /_ __  /_  __ \_ | /| / /
___  ___ |  / _  /   _  __/ _  / / /_/ /_ |/ |/ /
 _/_/  |_/_/  /_/    /_/    /_/  \____/____/|__/
[2020-04-24 10:50:09,782] {dagbag.py:90} INFO - Filling up the DagBag from /x/airflow/dags
Running the Gunicorn Server with:
Workers: 4 sync
Host: 0.0.0.0:8080
Timeout: 120
Logfiles: - -
=================================================================

Error: No module named 'airflow'
~/o/nixpkgs> git log | head -n5
commit c9e02db236a396f31c26efc03e6d0c6ee2edaacb
Merge: a9a38f9ad22 4328c327134
Author: Michael Raskin <7c6f434c@mail.ru>
Date:   Fri Apr 24 15:13:30 2020 +0000
```
