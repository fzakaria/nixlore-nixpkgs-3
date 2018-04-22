From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Sun, 22 Apr 2018 21:51:44 +0000
Message-ID: <39336.c383415204@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383415204
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run your command as root for the daemon (and having corrected `--database-path` to `--database_path`) it gives me this error:
```bash
$ sudo result/bin/osqueryd --pidfile /tmp/osq.pid --database_path /tmp/test.db --logger_path /tmp/osq.log
E0422 23:39:28.478080 19220 init.cpp:565] Cannot activate filesystem logger plugin:
  Could not create file: /tmp/osq.log/osqueryd.results.log
```

Even running with root doesn't make it work. 

Here is the strace tail:

    ioprio_set(IOPRIO_WHO_PGRP, 0, IOPRIO_PRIO_VALUE(IOPRIO_CLASS_NONE, 3)) = -1 EINVAL (Invalid argument)
    stat("/etc/osquery/extensions.load", 0x7ffdc8deb0d0) = -1 ENOENT (No such file or directory)
    mmap(NULL, 8392704, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f3578b0f000
    mprotect(0x7f3578b10000, 8388608, PROT_READ|PROT_WRITE) = 0
    clone(child_stack=0x7f357930b2b0, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0x7f357930f9d0, tls=0x7f357930f700, child_tidptr=0x7f357930f9d0) = 29741
    futex(0x7f357930f9d0, FUTEX_WAIT, 29741, NULL[0;31mE0422 23:44:55.228698 29742 init.cpp:565] Cannot activate filesystem logger plugin: Could not create file: /tmp/osq.log/osqueryd.results.log
    [m) = 0
    close(4)                                = 0
    exit_group(78)                          = ?
    +++ exited with 78 +++

I thought it might have something to do with me using ZFS, but I also tried it with a tmpfs but I get exactly the same error.
