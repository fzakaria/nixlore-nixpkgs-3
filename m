From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: `python setup.py test` is deprecated
Date: Thu, 24 Oct 2019 09:26:49 +0000
Message-ID: <71897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71897
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `test` command of `setuptools` has been [deprecated](https://github.com/pypa/setuptools/pull/1878). Packages should stop using it, we should stop using it as a default `checkPhase`.

**Additional context**
The command is currently used as the default `checkPhase`. It was not uncommon that we had to set a custom `checkPhase`, typically `pytest` or `nosetests`. Now that the command is being deprecated/removed, we can expect more variation in commands to be used. Upstream does encourage the use of `tox`, although I think we should generally avoid it because it's a relatively heavy. (OK, not very heavy, but because it has Python deps we can't use it for core packages because of the DAG)

**Related**
- https://github.com/pypa/setuptools/pull/1878
- https://github.com/pypa/setuptools/issues/1684
- https://discuss.python.org/t/proposal-for-tests-entry-point-in-pyproject-toml/2077

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71897
