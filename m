From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psutil: 5.6.7 -> 5.7.0
Date: Sun, 23 Feb 2020 04:38:06 +0000
Message-ID: <80772.r363065187@nixpkgs.nixlore.dev>
In-Reply-To: <80772@nixpkgs.nixlore.dev>
References: <80772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80772#pullrequestreview-363065187
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't build in python 2.7. It requires mock to be installed for the tests.
```bash
==================================== ERRORS ====================================
_______________________ ERROR collecting test_system.py ________________________
ImportError while importing test module '/nix/store/gbc2846c47iwii1w57xpma8kyiyvkh8n-python2.7-psutil-5.7.0/lib/python2.7/site-packages/psutil/tests/test_system.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gbc2846c47iwii1w57xpma8kyiyvkh8n-python2.7-psutil-5.7.0/lib/python2.7/site-packages/psutil/tests/__init__.py:62: in <module>
    import mock  # NOQA - requires "pip install mock"
E   ImportError: No module named mock
!!!!!!!!!!!!!!!!!!! Interrupted: 1 errors during collection !!!!!!!!!!!!!!!!!!!!
=========================== 1 error in 0.16 seconds ============================
```
