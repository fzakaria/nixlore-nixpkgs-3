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
Message-ID: <20261216232752.cKfVbBBfAH3OF9vfaHyXRk8R76j6tw7CucBl8eqn5hU@z>

```
FAIL: malloc/tst-malloc-too-large-threaded-main
FAIL: nss/tst-nss-files-hosts-getent
```

```
puna@Yubel ~> cat /nix/var/nix/builds/nix-build-glibc-2.44-57.drv-2034003-4014492334/build/glibc-2.44/build/malloc/tst-malloc-too-large-threaded-main.out
Timed out: killed the child process
Termination time: 2026-12-16T18:44:00.505602331
Last write to standard output: 2026-12-16T18:43:40.474566925

puna@Yubel ~> cat /nix/var/nix/builds/nix-build-glibc-2.44-57.drv-2034003-4014492334/build/glibc-2.44/build/nss/tst-nss-files-hosts-getent.out
Timed out: killed the child process
Termination time: 2026-12-16T20:31:45.565640233
Last write to standard output: 2026-12-16T20:31:25.549843305
```

`Timed out: killed the child process`:
https://sourceware.org/git/?p=glibc.git;a=blob;f=support/support_test_main.c;h=19fe119de77607a8ee01c66d0ebe092fb118b41a;hb=HEAD#l162

~~Seems to `SIGKILL` child processes (sometimes a group of them), and expects them to have finished halting within \~ 0.5 seconds (checking every 0.1 second)?
https://sourceware.org/git/?p=glibc.git;a=blob;f=support/support_test_main.c;h=19fe119de77607a8ee01c66d0ebe092fb118b41a;hb=HEAD#l129~~

~~So prolly issues with system load, considering that this machine is quite the potato. Yay… Should be no harm in checking for longer ig, will try that abunch and see if that gets rid of it…~~

Edit: No wait, this is a signal handler that gets called when another timeout is hit. Looking…
