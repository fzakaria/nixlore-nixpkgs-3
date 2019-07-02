From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.robotframework: 3.0.4 -> 3.1.2
Date: Tue, 02 Jul 2019 06:01:09 +0000
Message-ID: <63892.r256678170@nixpkgs.nixlore.dev>
In-Reply-To: <63892@nixpkgs.nixlore.dev>
References: <63892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63892#pullrequestreview-256678170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff looks good to me

Not related to the changes you made, but noticed this during the nix-review

```
builder for '/nix/store/m0y2r8rddxc7s4sydzvmxyj5xfsvicz4-python2.7-pytest-3.10.1.drv' failed with exit code 1; last 10 log lines:
  >       use 'pytest --fixtures [testpath]' for help on them.

  /build/pytest-of-nixbld/pytest-0/test_installed_plugin_rewrite0/test_foo.py:4
  =========================== 2 error in 0.01 seconds ============================
  =========================== short test summary info ============================
  FAIL testing/test_assertion.py::TestImportHookInstallation::()::test_installed_plugin_rewrite[development-plain]
  SKIP [1] /build/pytest-3.10.1/testing/acceptance_test.py:934: could not import 'zipapp'
  XFAIL testing/acceptance_test.py::TestInvocationVariants::()::test_noclass_discovery_if_not_testcase
    decide: feature or bug
  == 1 failed, 100 passed, 1 skipped, 1 deselected, 1 xfailed in 38.68 seconds ===
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
