From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphite: fix carbonCache graphiteWeb graphiteApi
Date: Sat, 12 Mar 2016 01:09:48 +0000
Message-ID: <13854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13854
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit implements the changes necessary to start up a graphite carbon Cache
with twisted and start the corresponding graphiteWeb service.
Dependencies need to be included via python buildEnv to include all recursive
implicit dependencies.

Additionally cairo is a requirement of graphiteWeb and pycairo is not a standard
python package (buildPythonPackage) and therefore cannot be included via
buildEnv. It also needs cairo in the Library PATH.

I have not tested all api functions (just that the service comes up) but i checked that a `real` graph gets built via graphiteWeb. 
[update] i tested the `graphiteApi` with grafana and building graphs worked well (flot and png).
###### Things done:
- [x] Built on platform(s): Linux
- [x] Tested startup of carbonCache graphiteApi and graphiteWeb
- [x] Tested WebInterface and graph building
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

/cc @fpletz  @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13854
base-commit: 5e6798d7b7efbd14fb250ad9003d2977146d30d6
