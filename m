From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 21:01:27 +0000
Message-ID: <40556.c389312080@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-389312080
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test at least fails for me. Should be easy to patch by replacing `/bin/sleep` in the file:

```
FAIL: tioselectors.nim C
Test "tests/async/tioselectors.nim" in category "async"
Failure: reExitcodesDiffer
Expected:
exitcode: 0
Gotten:
exitcode: 1
Output:
tioselectors.nim(466)    tioselectors
tioselectors.nim(164)    process_notification_test
osproc.nim(830)          startProcess
osproc.nim(942)          startProcessAuxFork
oserr.nim(110)           raiseOSError
Error: unhandled exception: Operation now in progress
Additional info: Could not find command: '/bin/sleep'. OS error: No such file or directory [OSError]
```
