From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fix-airflow: fix dependencies
Date: Thu, 13 Feb 2020 07:21:16 +0000
Message-ID: <79989.c585587544@nixpkgs.nixlore.dev>
In-Reply-To: <79989@nixpkgs.nixlore.dev>
References: <79989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79989#issuecomment-585587544
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failure is upstream issue
```
builder for '/nix/store/42r4phhbismzhzqn0jmc09whbxlnnbav-python3.8-apache-airflow-1.10.5.drv' failed with exit code 1; last 10 log lines:
  airflow.models.dagbag.DagBag: DEBUG: Importing /build/source/airflow/example_dags/example_passing_params_via_test_command.py
  airflow.models.dagbag.DagBag: DEBUG: Loaded DAG <DAG: example_passing_params_via_test_command>
  airflow.models.dagbag.DagBag: DEBUG: Importing /build/source/airflow/example_dags/subdags/subdag.py
  --------------------- >> end captured logging << ---------------------

  ----------------------------------------------------------------------
  Ran 56 tests in 17.394s

  FAILED (errors=3, failures=1)
  [2020-02-13 07:18:18,927] {settings.py:238} DEBUG - Disposing DB connection pool (PID 455)
cannot build derivation '/nix/store/fyq4rvznfjapmzfsw38cnp748sayrsw8-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/fyq4rvznfjapmzfsw38cnp748sayrsw8-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79989
1 package failed to build:
python38Packages.apache-airflow

1 package built:
apache-airflow
```
