From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyramid: make the dependency on Sphinx optional
Date: Fri, 27 Dec 2019 22:52:51 +0000
Message-ID: <76593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76593
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As of now the pyramid package depends on the package `Sphinx` which is originally on the `docs_extras`  section of the package definition: https://github.com/Pylons/pyramid/blob/1.10.4/setup.py#L46

This brings in a big chunk of dependencies that are added on the `propagatedBuildInputs` for an unclear advantage. As of now the dependency on `Sphinx` brings in also a dependency on `SQLAlchemy` making it very difficult to override it for a database applications that uses pyramid.

Would it be possible/feasible to duplicate the package building one without all that chunk of doc-only dependencies? 

Should I propose a PR?

Maintainer information:
```yaml
attribute:
  - python27Packages.pyramid
  - python37Packages.pyramid
  - python38Packages.pyramid  
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76593
