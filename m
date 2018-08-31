From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Finalize ntpd fix for ntp#27
Date: Fri, 31 Aug 2018 20:56:46 +0000
Message-ID: <45885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45885
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[16:54:10] <clever> gchristensen: we will want to make sure ntpd still works on the next nixos release
[16:54:22] <gchristensen> clever: 'h?
[16:54:24] <clever> gchristensen: there is a bug that causes it to half die, but not quit, after a few hours of uptime
[16:54:33] <gchristensen> okay
[16:54:40] <samueldr> clever: is this tracked?
[16:54:44] <clever> pip3000: no ; at the end of the file
[16:55:05] <clever> samueldr: https://github.com/ntp-project/ntp/pull/27
[16:55:07] <{^_^}> ntp-project/ntp#27 (by cleverca22, 11 weeks ago, open): fix the seccomp filter to include a few previously missed syscalls
[16:55:18] <samueldr> (tracked in nixpkgs)
[16:55:40] <clever> i had filed a PR, then it got merged, then i noticed a typo that means i only fixed 32bit ntpd, lol
[16:55:52] <clever> havent gotten around to a 2nd pr or a proper issue
[16:56:17] <clever> https://github.com/quixoftic/nixpkgs-quixoftic/commit/a3db72a697068c6deadc812a05cd58b5e7835862#diff-ba2b2a69f2886f7fc387b30c61ecd706R14
```
 * https://logs.nix.samueldr.com/nixos/2018-08-31#1535748645-1535748771;

This'll need to be completely fixed.

See:
 * https://github.com/ntp-project/ntp/pull/27

cc @cleverca22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45885
