From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Python: autogenerate PyPI source data
Date: Sat, 23 Apr 2016 14:51:21 +0000
Message-ID: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently PyPI changed their url scheme. Therefore, when a package is updated the entire url needs to be updated. That was it for me. I think we need a way to autogenerate PyPI source data. See also issue #11587. I recommend we discuss autogenerating PyPI data in this issue, and discuss in this PR only implementation details.

To do:
- [ ] test whether all packages build (https://headcounter.org/hydra/jobset/iElectric/python-wip, ~30 failing)
- [ ] document changes to `buildPythonPackage`
- [ ] announce changes
- [x] integrate meta.description, meta.homepage and meta.license

Possible improvements:
- [ ] add a `pypi ? False` option to determine whether to use PyPI or not. Currently it is determined automatically.
- [ ] parse licenses

Regressions:
- packages that specify both name and version, and have the version already included in the name will show the version twice now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14927
base-commit: 268ae334d996574614bfa5678273f30eda9fe278
