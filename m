From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapPythonPrograms: fix sys.argv[0] regression
Date: Wed, 01 Jul 2015 19:43:36 +0000
Message-ID: <8593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8593
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 5f557885313088a235762d3c ("adding docs to python wrap.sh") had the
unfortunate side-effect of changing sys.argv[0] in wrapped python programs.

Here is an example from the 'pytest' package, before commit 5f55788 (note
sys.argv[0] = 'py.test'):

  $ head $(head $(nix-build -A pythonPackages.pytest)/bin/py.test | tail -1 | awk '{print $2}')
  #!/nix/store/fzsbv209kna7bz6c89g9h1b2q3hmkaaz-python-2.7.9/bin/python2.7
  # EASY-INSTALL-ENTRY-SCRIPT: 'pytest==2.6.2','console_scripts','py.test'
  import sys; sys.argv[0] = 'py.test'

And after commit 5f55788 (note sys.argv[0] = 'pytest-2.6.2'):

  $ head $(head $(nix-build -A pythonPackages.pytest)/bin/py.test | tail -1 | awk '{print $2}')
  #!/nix/store/fzsbv209kna7bz6c89g9h1b2q3hmkaaz-python-2.7.9/bin/python2.7
  # EASY-INSTALL-ENTRY-SCRIPT: 'pytest==2.6.2','console_scripts','py.test'
  import sys; sys.argv[0] = 'pytest-2.6.2'

This change in turn broke the 'argh' module, because its tests expect
sys.argv[0] to be "py.test ...", and not "pytest-2.6.2 ..." (rightfully so).

Fix by renaming variable $f back to $i, because $i is used by
@magicalSedExpression@ to inject sys.argv[0].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8593
base-commit: 87836a2a21f04cd7bcfcd243edbf912845bdf382
