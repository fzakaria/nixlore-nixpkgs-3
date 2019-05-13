From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 00:27:30 +0000
Message-ID: <61250.c491642024@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491642024
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer @tobim This breaks the build for me, because a test fails:
```
NIX_PATH=nixpkgs=. nix-build --no-link -E 'with (import <nixpkgs> {}); pkgsMusl.coreutils'
````
```
    FAIL: tests/misc/date-debug
    ===========================

    --- exp2        2019-05-12 20:56:26.336030282 +0000
    +++ out2        2019-05-12 20:56:26.339030405 +0000
    @@ -4,7 +4,7 @@
     date: using specified time as starting value: '02:30:00'
     date: error: invalid date/time value:
     date:     user provided time: '(Y-M-D) 2006-04-02 02:30:00'
    -date:        normalized time: '(Y-M-D) 2006-04-02 03:30:00'
    +date:        normalized time: '(Y-M-D) 2006-04-02 01:30:00'
     date:                                             --
     date:      possible reasons:
     date:        non-existing due to daylight-saving time;
    FAIL tests/misc/date-debug.sh (exit status: 1)

...

============================================================================
Testsuite summary for GNU coreutils 8.31
============================================================================
# TOTAL: 616
# PASS:  470
# SKIP:  145
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
```
This is on commit 3c37e94789a300361fc22f2e641dba610bbb9734 (the merge of this to `master`).

Did it build for you?
