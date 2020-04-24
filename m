From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Fri, 24 Apr 2020 08:27:29 +0000
Message-ID: <84512.c618878143@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-618878143
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue when installing apache-airflow top-level application:

```
~/ $ nix-env -i apache-airflow
installing 'apache-airflow-1.10.5'

~/ $ airflow initdb
[2020-04-24 04:25:36,700] {__init__.py:51} INFO - Using executor SequentialExecutor
DB: sqlite:////home/afarkas/airflow/airflow.db
[2020-04-24 04:25:37,588] {db.py:369} INFO - Creating tables
INFO  [alembic.runtime.migration] Context impl SQLiteImpl.
INFO  [alembic.runtime.migration] Will assume non-transactional DDL.
Done.

~/ $ airflow webserver
[2020-04-24 04:25:44,856] {__init__.py:51} INFO - Using executor SequentialExecutor
  ____________       _____________
 ____    |__( )_________  __/__  /________      __
____  /| |_  /__  ___/_  /_ __  /_  __ \_ | /| / /
___  ___ |  / _  /   _  __/ _  / / /_/ /_ |/ |/ /
 _/_/  |_/_/  /_/    /_/    /_/  \____/____/|__/
[2020-04-24 04:25:45,787] {dagbag.py:90} INFO - Filling up the DagBag from /home/afarkas/airflow/dags
Running the Gunicorn Server with:
Workers: 4 sync
Host: 0.0.0.0:8080
Timeout: 120
Logfiles: - -
=================================================================

Error: No module named 'airflow'

```
