From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BIND server is broken with seccomp enabled
Date: Tue, 09 May 2017 14:09:11 +0000
Message-ID: <25645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25645
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried to update a kvm-virtualized server I run with NixOS to `release-17.03`. The result was that the `named` server is completely broken. It freezes at startup, regardless of what configuration I run it with, and then it cannot be terminated except with SIGKILL. The systemd journal and `dmesg` contain no helpful output. I used `strace` on the process and got these last lines:

~~~
prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0)  = 0
seccomp(SECCOMP_SET_MODE_STRICT, 1, NULL) = -1 EINVAL (Invalid argument)
seccomp(SECCOMP_SET_MODE_FILTER, 0, {len=35, filter=0x87dfa0}) = 0
getpid()                                = ?
~~~

I re-compiled BIND with seccomp disabled, and then everything worked fine, so I'm pretty sure that's the cause of this problem.

That issue feels rather serious.

Cc: @fpletz 
Possibly related: https://github.com/NixOS/nixpkgs/issues/23431

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25645
