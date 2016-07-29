From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Fri, 29 Jul 2016 12:22:29 +0000
Message-ID: <17316.c236166634@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-236166634
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable on darwin fails massively in the test suite :( No idea where that comes from:

```
failures:
    sys::ext::net::test::basic
    sys::ext::net::test::iter
    sys::ext::net::test::test_connect_unix_datagram
    sys::ext::net::test::test_read_timeout
    sys::ext::net::test::test_read_with_timeout
    sys::ext::net::test::test_unix_datagram
    sys::ext::net::test::test_unix_datagram_recv
    sys::ext::net::test::test_unnamed_unix_datagram
    sys::ext::net::test::timeouts
    sys::ext::net::test::try_clone

test result: FAILED. 739 passed; 10 failed; 2 ignored; 0 measured
```

This might be related to the very horribly broken and misconfigured system I'm using for building here - I don't have access to a clean machine. 

Anyway - the bootstrap code now works fine. Fixing the build itself should be a different issue (and this PR is about `unstable` and `beta` anyway)
