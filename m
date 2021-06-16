From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Wed, 16 Jun 2021 01:29:00 +0000
Message-ID: <84989.rc652280638@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r652280638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -15,18 +25,37 @@ buildPythonPackage rec {
> [...]
> -  patchPhase = ''
> -    sed -i 's/version=version/version="${version}"/' setup.py
> +  postPhase = ''
> +    substituteInPlace setup.py \
> +      --replace "version=version" 'version="${version}"'
> +
> +    substituteInPlace plugins/Unix/test.py \
> +      --replace "/bin/ls" "ls" \

```
======================================================================
FAIL: testCall (Unix.test.UnixTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/xwq92vhldzyh6m39jbhx7z985yhf8h03-python3.8-limnoria-2021.03.13/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Unix/test.py", line 171, in testCall
    self.assertNotError('unix call /bin/ls /')
  File "/nix/store/xwq92vhldzyh6m39jbhx7z985yhf8h03-python3.8-limnoria-2021.03.13/lib/python3.8/site-packages/supybot/test.py", line 358, in assertNotError
    self.assertFalse(m.args[1].startswith('Error:'),
AssertionError: True is not false : 'unix call /bin/ls /' errored: Error: It seems the requested command was not available ([Errno 2] No such file or directory: '/bin/ls').

======================================================================
FAIL: testShellForbidden (Unix.test.UnixTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/xwq92vhldzyh6m39jbhx7z985yhf8h03-python3.8-limnoria-2021.03.13/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Unix/test.py", line 176, in testShellForbidden
    self.assertNotError('unix call /bin/ls /')
  File "/nix/store/xwq92vhldzyh6m39jbhx7z985yhf8h03-python3.8-limnoria-2021.03.13/lib/python3.8/site-packages/supybot/test.py", line 358, in assertNotError
    self.assertFalse(m.args[1].startswith('Error:'),
AssertionError: True is not false : 'unix call /bin/ls /' errored: Error: It seems the requested command was not available ([Errno 2] No such file or directory: '/bin/ls').

----------------------------------------------------------------------
Ran 1029 tests in 216.732s

FAILED (failures=2, skipped=14)
```
