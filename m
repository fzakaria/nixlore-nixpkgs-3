From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Mon, 29 Jul 2019 18:27:37 +0000
Message-ID: <64047.c516108491@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-516108491
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something looks sketchy here:
```
unittests/test_lib_agw_piectrl.py::lib_agw_piectrl_Tests::test_lib_agw_piectrlCtor PASSED [ 44%]
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/9pl2hgg3p2ijhzaycj2h77p3ny0vwfgy-python3.7-pytest-4.2.1/lib/python3.7/site-packages/_pytest/main.py", line 203, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/9pl2hgg3p2ijhzaycj2h77p3ny0vwfgy-python3.7-pytest-4.2.1/lib/python3.7/site-packages/_pytest/main.py", line 243, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)

[SNIP]

INTERNALERROR>     pytest.fail('Timeout >%ss' % timeout)
INTERNALERROR>   File "/nix/store/9pl2hgg3p2ijhzaycj2h77p3ny0vwfgy-python3.7-pytest-4.2.1/lib/python3.7/site-packages/_pytest/outcomes.py", line 113, in fail
INTERNALERROR>     raise Failed(msg=msg, pytrace=pytrace)
INTERNALERROR> Failed: Timeout >60.0s

== 19 failed, 754 passed, 6 skipped, 1 xfailed, 68 warnings in 524.68 seconds ==
```
Does it just abort the rest of the test process on a timeout? Note the last PASSED is at 44%.

Edit: The help string _does_ say `"Timeout, in seconds, for stopping stuck test cases. (Currently not working as expected, so disabled by default.)"`
