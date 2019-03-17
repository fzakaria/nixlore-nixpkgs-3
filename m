From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.arbtt: 0.10.1 -> 2019-01-27, dontCheck
Date: Sun, 17 Mar 2019 08:41:43 +0000
Message-ID: <57585.c473635179@nixpkgs.nixlore.dev>
In-Reply-To: <57585@nixpkgs.nixlore.dev>
References: <57585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57585#issuecomment-473635179
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You wish is my command. Uploaded as 0.10.2.

Thank you very much. :-) We got the update in e98e4d21fa6744da13cd08fd4ebf585fdcdb19c2. So the only issue that's left is the failing test suite:

~~~

Running 1 test suites...
Test suite test: RUNNING...
Tests
  Golden tests
    dump small:                                                         FAIL
      arbtt-dump: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    import small:                                                       FAIL
      arbtt-import: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    dump small JSON:                                                    FAIL
      arbtt-dump: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    import small JSON:                                                  FAIL
      arbtt-import: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    import small JSON (list):                                           FAIL
      arbtt-import: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    recover small:                                                      FAIL
      arbtt-recover: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    stats small:                                                        FAIL
      arbtt-stats: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    stats small csv:                                                    FAIL
      arbtt-stats: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    stats small unicode:                                                FAIL
      arbtt-stats: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    stats gap handling:                                                 FAIL
      arbtt-stats: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
    condition binding stats:                                            FAIL
      arbtt-stats: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
  Regression tests
    Issue #4:                                                           OK
    Issue #5:                                                           OK
    Issue #14:                                                          OK
  Parser tests
    Parse condition bindings:                                           OK
    Trying to bind reserved identifiers:                                OK
    Reference bound condition identifiers:                              OK
    Parse condition binding usage in rule:                              OK
    Reference unbound condition identifier:                             OK
    Variables are only accessible within the condition assignment body: OK

11 out of 20 tests failed (0.00s)
Test suite test: FAIL
~~~
