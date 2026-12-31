From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hypothesis: 6.168.1 -> 6.178.0
Date: Thu, 31 Dec 2026 23:08:11 +0000
Message-ID: <608223.c8267661569@nixpkgs.nixlore.dev>
In-Reply-To: <608223@nixpkgs.nixlore.dev>
References: <608223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608223#issuecomment-8267661569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python3Packages.probatio` on staging-next:
```
___________________________ test_matches_voluptuous ____________________________
  + Exception Group Traceback (most recent call last):
  |   File "/build/source/tests/test_fuzz_engine.py", line 45, in test_matches_voluptuous
  |     @settings(
  |     
  | ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
  +-+---------------- 1 ----------------
    | Traceback (most recent call last):
    |   File "/build/source/tests/test_fuzz_engine.py", line 69, in test_matches_voluptuous
    |     assert expected[1] <= actual[1]
    | AssertionError: assert {('b',)} <= {('a',)}
    |   
    |   Extra items in the left set:
    |   ('b',)
    | Failing test case: test_matches_voluptuous(
    |     spec=('dict', {}, None, (('extra', 'str_key'), ('literal', None), ('length', 0, 2))),
    |     value={'a': None, 'b': ''},
    | )
    | 
    | You can reproduce this test case by temporarily adding @reproduce_failure('6.178.0', b'AXicc2RlcGRwZAJiFkceMIuJ0REkxACiGB2ZGhgATg8EcA==') as a decorator on your test function
    +---------------- 2 ----------------
    | Traceback (most recent call last):
    |   File "/build/source/tests/test_fuzz_engine.py", line 65, in test_matches_voluptuous
    |     assert actual[0] == expected[0]
    | AssertionError: assert 'err' == 'ok'
    |   
    |   - ok
    |   + err
    | Failing test case: test_matches_voluptuous(
    |     spec=(lambda fields, extra, catchall: ('dict', fields, extra, catchall))(
    |         {},
    |         None,  # or any other generated value
    |         (('extra', 'str_key'), ('type', int), ('type', str)),
    |     ),
    |     value={'a': 0},
    | )
    | 
    | You can reproduce this test case by temporarily adding @reproduce_failure('6.178.0', b'AXicc2RlcGRwZHJkgEJGRyZGKIOBAQA1FQNa') as a decorator on your test function
    +------------------------------------
```
I cherry-picked the commit onto master to reproduce the failure.
