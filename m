From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc.passthru.tests.withCheck on {aarch64,powerpc64}-linux
Date: Wed, 16 Dec 2026 23:27:52 +0000
Message-ID: <601978.c7789188102@nixpkgs.nixlore.dev>
In-Reply-To: <601978@nixpkgs.nixlore.dev>
References: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7789188102
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAIL: malloc/tst-malloc-too-large-threaded-main
FAIL: nss/tst-nss-files-hosts-getent
```

It's hitting this line:
https://sourceware.org/git/?p=glibc.git;a=blob;f=support/support_test_main.c;h=19fe119de77607a8ee01c66d0ebe092fb118b41a;hb=HEAD#l162

Seems to `SIGKILL` child processes (sometimes a group of them), and expects them to have finished halting within \~ 0.5 seconds (checking every 0.1 second)?
https://sourceware.org/git/?p=glibc.git;a=blob;f=support/support_test_main.c;h=19fe119de77607a8ee01c66d0ebe092fb118b41a;hb=HEAD#l129

So issues with system load, yay… Should be no harm in checking for longer ig, will try that abunch and see if that gets rid of it…
