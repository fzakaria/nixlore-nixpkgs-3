From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: gunicorn: 19.9.0 -> 20.0.4 upgrade broke apache-airflow
Date: Mon, 20 Jan 2020 08:41:04 +0000
Message-ID: <78084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78084
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
apache-airflow requires gunicorn at or above 19.5 and below 20.0, therefore the upgrade of gunicorn broke apache-airflow build:
```
ERROR: Could not find a version that satisfies the requirement gunicorn<20.0,>=19.5.0 (from apache-airflow==1.10.5) (from versions: none)
ERROR: No matching distribution found for gunicorn<20.0,>=19.5.0 (from apache-airflow==1.10.5)
```
**To Reproduce**
Attempt to use apache-airflow package. E.g.:
```
nix-shell -p python37Packages.apache-airflow
```
This triggers a re-build of apache-airflow which will finally fail because of unsatisfied version requirement.

**Expected behavior**
apache-airflow package is usable (in the particular example, shell opens and apache airflow can be imported in python).

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
The same issue can be observed in hydra  builds, e.g.:
https://hydra.nixos.org/build/110444491/nixlog/1

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78084
